import "package:caffeine/caffeine.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:grpc/grpc_web.dart" show GrpcError, StatusCode;
import "package:pool_app/net/api.dart";
import "package:pool_app/state/session.dart";
import "package:web/web.dart" as web;

part "app.freezed.dart";

/// The root scope: the client, who you are, and where you are.
///
/// Nothing here is passed down a constructor. A widget that needs the server
/// reads [api]; a widget that needs your three words reads [myWords]. That is
/// what keeps the screens free of plumbing, and it is what lets a test swap
/// any of it out with a `MappingStoreOverride` without touching a widget.

/// Where the API lives and which build this is, read from the page.
///
/// Meta tags rather than compile-time constants. The API address differs
/// between a laptop talking to the box over the tailnet and the public host,
/// and the build id is stamped at deploy time — reading both at runtime means
/// one bundle serves either.
String _config(String name, String fallback) {
  final content =
      web.document
          .querySelector('meta[name="$name"]')
          ?.getAttribute("content") ??
      "";
  return content.isEmpty ? fallback : content;
}

/// The server, as seen from the browser. Closed with the scope that owns it.
final api = Store<PoolApi>.accum((ctx) {
  final client = PoolApi.connect(
    base: Uri.parse(_config("pool-api", web.window.location.origin)),
    buildId: _config("pool-build", "1"),
  );
  ctx.on(ctx.dispose, (_) async* {
    await client.close();
  });
  return client;
}, debugLabel: "api");

/// Who you are, as far as the server is concerned.
///
/// There is nothing to sign in to: on first launch the app mints three words
/// and a token, and thereafter reads them back out of local storage.
@freezed
sealed class Identity with _$Identity {
  /// Asking the server for three words, or reading them off this device.
  const factory Identity.minting() = Minting;

  const factory Identity.known(Session session) = Known;

  /// The table could not be reached. Recoverable by firing
  /// [establishIdentity] again, which is the whole of the retry mechanism.
  const factory Identity.stranded(Object error) = Stranded;
}

const establishIdentity = Event<void>(debugLabel: "establishIdentity");

/// How many times minting is attempted before the player is told. Four, at
/// 400 ms doubling, is under three seconds of trying — long enough to outlast
/// a blocked request or a network handover, short enough that a server which
/// is genuinely gone is still reported promptly.
const _mintAttempts = 4;

const _storage = SessionStorage();

final identity = Store<Identity>.accum((ctx) {
  ctx.on(
    establishIdentity,
    (_) async* {
      yield const Identity.minting();
      final stored = _storage.load();
      if (stored != null) {
        yield Identity.known(stored);
        return;
      }
      // Minting is the one request with nothing behind it: it fails and there
      // is no app, only a button. So a failure here is retried before it is
      // believed. What sits between a phone and the server — a CDN deciding
      // the request looks automated, a network changing mid-handshake — fails
      // one request and not the next, and asking a player to tap "try again"
      // is asking them to do a backoff by hand.
      var wait = const Duration(milliseconds: 400);
      for (var attempt = 1; ; attempt++) {
        try {
          final minted = await api(ctx).mint();
          final session = Session(
            token: minted.token,
            publicId: minted.publicId,
          );
          _storage.save(session);
          yield Identity.known(session);
          return;
        } on Object catch (error) {
          if (attempt >= _mintAttempts) {
            yield Identity.stranded(error);
            return;
          }
          await Future<void>.delayed(wait);
          wait *= 2;
        }
      }
    },
    // One identity at a time: a second tap on "try again" while the first is
    // still in flight would mint a second player.
    concurrency: Concurrency.drop,
  );
  establishIdentity(ctx);
  return const Identity.minting();
}, debugLabel: "identity");

/// The credential, for the stores that talk to the server. Null until an
/// identity exists, which is the only state in which no request can be made.
final session = identity.select(
  (it) => switch (it) {
    Known(:final session) => session,
    _ => null,
  },
  debugLabel: "session",
);

/// Your three words. The only part of an identity a screen ever needs, which
/// is why the session itself never reaches one.
final myWords = identity.select(
  (it) => switch (it) {
    Known(:final session) => session.publicId,
    _ => "",
  },
  debugLabel: "myWords",
);

/// Where the app is.
///
/// Navigation is state like everything else: a screen is opened by yielding a
/// destination, not by pushing a route out of a callback. That is what lets a
/// store open a match the moment it creates one, with no context to carry
/// across an await and nothing to unwind if the widget has gone.
@freezed
sealed class Destination with _$Destination {
  const factory Destination.lobby() = AtLobby;

  const factory Destination.table(String matchId) = AtTable;

  const factory Destination.record() = AtRecord;
}

const openMatch = Event<String>(debugLabel: "openMatch");
const openRecord = Event<void>(debugLabel: "openRecord");
const goBack = Event<void>(debugLabel: "goBack");

final destination = Store<Destination>.accum((ctx) {
  ctx
    ..on(openMatch, (matchId) async* {
      yield Destination.table(matchId);
    })
    ..on(openRecord, (_) async* {
      yield const Destination.record();
    })
    ..on(goBack, (_) async* {
      yield const Destination.lobby();
    });
  return const Destination.lobby();
}, debugLabel: "destination");

/// The server has refused this build.
///
/// A service worker can outlive a deploy, and a stale client silently
/// misreading a changed message is worse than one that is told to update —
/// which is the whole reason every request carries its build id. Retrying
/// cannot help, so this is terminal until the page is reloaded.
const outdated = Event<void>(debugLabel: "outdated");

final Store<bool> stale = Store.accum((ctx) {
  ctx.on(outdated, (_) async* {
    yield true;
  });
  return false;
}, debugLabel: "stale");

/// Whether a failure is the server saying this bundle is too old.
bool isOutdated(Object error) =>
    error is GrpcError &&
    error.code == StatusCode.failedPrecondition &&
    (error.message ?? "").startsWith("min_client_version=");

/// Something worth saying to the player, shown for a few seconds wherever
/// they are. Anything that can fail silently is a bug waiting to be reported
/// as "nothing happens".
const noticed = Event<String>(debugLabel: "noticed");

final Store<String?> notice = Store.accum((ctx) {
  ctx.on(
    noticed,
    (message) async* {
      yield message;
      await Future<void>.delayed(const Duration(seconds: 4));
      yield null;
    },
    // A new thing to say replaces the old one and restarts its welcome.
    concurrency: Concurrency.restart,
  );
  return null;
}, debugLabel: "notice");

/// What to call somebody.
///
/// The three words are the identity and are how anybody is found; a nickname
/// is a label on top of them, and an absent one simply leaves the words to
/// speak for themselves.
String nameOf({required String publicId, required String nickname}) =>
    nickname.isEmpty ? publicId : nickname;

/// A key that makes a retry after a dropped mobile connection return the
/// original result instead of doing the thing twice.
String idempotencyKey() => DateTime.now().microsecondsSinceEpoch.toString();

/// gRPC failures carry a sentence written for the player; the code, the
/// details and the trailers beside it are for us.
///
/// Reading it off the end of `toString` — which is what this used to do —
/// lands inside the trailers map and shows the player "{})".
/// Whether a failure was the request not arriving, rather than the server
/// refusing it.
///
/// The server answers everything with a gRPC status, its failures included
/// (SPEC §8), so a reply carrying none did not come from the server. That is
/// what package:grpc reports as UNKNOWN — with a guess about CORS, which it
/// reliably is not — when the browser hands it back an HTTP status of zero,
/// and what it reports as UNAVAILABLE when a connection never opened at all.
/// Both mean the same thing: nothing was decided, so it is safe to ask again.
bool isTransport(Object error) =>
    error is GrpcError &&
    (error.code == StatusCode.unknown ||
        error.code == StatusCode.unavailable);

/// Repeat [attempt] while it keeps failing for reasons that are not its own.
///
/// Only transport failures are retried, and only a request that may safely be
/// repeated should be passed here — which means one carrying an idempotency
/// key, generated once by the caller so that every attempt is the same
/// request and the server can recognise it as such.
Future<T> insisting<T>(Future<T> Function() attempt, {int times = 3}) async {
  var wait = const Duration(milliseconds: 250);
  for (var n = 1; ; n++) {
    try {
      return await attempt();
    } on Object catch (error) {
      if (n >= times || !isTransport(error)) {
        rethrow;
      }
      await Future<void>.delayed(wait);
      wait *= 2;
    }
  }
}

String humanise(Object error) => switch (error) {
  // Every reply the server sends carries a gRPC status, its failures included
  // (SPEC §8). So a reply without one did not come from the server: something
  // in between answered instead — a CDN's block page, a captive portal — or
  // nothing answered at all. package:grpc's own wording for this guesses at
  // CORS, which is the one thing it is reliably not, and it sends whoever
  // reads it looking in the wrong place.
  GrpcError() when isTransport(error) =>
    "No answer from the table. The connection dropped, or something between "
        "this app and the server turned the request away.",
  GrpcError(:final String message) => message,
  _ => error.toString(),
};
