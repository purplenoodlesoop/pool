import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/play.pb.dart" as play;
import "package:pool_app/net/api.dart";
import "package:pool_app/state/session.dart";
import "package:pool_app/state/stores.dart";
import "package:pool_app/theme.dart";
import "package:pool_app/ui/home_screen.dart";
import "package:web/web.dart" as web;

/// Where the API lives and which build this is, read from the page.
///
/// Meta tags rather than compile-time constants. The API address differs
/// between a laptop talking to the box over the tailnet and the public host,
/// and the build id is stamped at deploy time — reading both at runtime means
/// one bundle serves either. The build id travels on every request so the
/// server can refuse a client that a service worker has kept alive across a
/// deploy.
String _config(String name, String fallback) {
  final element = web.document.querySelector('meta[name="$name"]');
  final content = element?.getAttribute("content") ?? "";
  return content.isEmpty ? fallback : content;
}

void main() {
  runApp(
    PoolApp(
      api: PoolApi.connect(
        base: Uri.parse(_config("pool-api", web.window.location.origin)),
        buildId: _config("pool-build", "1"),
      ),
    ),
  );
}

/// Read every store once, so that its handlers are registered.
///
/// An accumulating store builds itself — and subscribes to its events — the
/// first time it is read. Anything fired before that is simply dropped, which
/// is silent and looks exactly like a stale server: the identity arrives, the
/// store never hears about it, and every derived value stays empty. Warming
/// the scope up front removes the ordering hazard entirely.
Scope _warmed(Scope scope) {
  scope
    ..read(session)
    ..read(matches)
    ..read(friends)
    ..read(connected)
    ..read(liveMatches)
    ..read(yourTurn);
  return scope;
}

class PoolApp extends StatelessWidget {
  const PoolApp({required this.api, super.key});

  final PoolApi api;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (_) => _warmed(Scope()),
    child: MaterialApp(
      title: "pool",
      debugShowCheckedModeBanner: false,
      theme: poolTheme,
      home: SessionGate(api: api),
    ),
  );
}

/// Establishes an identity, then keeps the subscription alive underneath the
/// whole app.
///
/// There is nothing to sign into: on first launch the app mints three words
/// and a token, and thereafter it reads them back out of local storage. The
/// subscription is the only source of truth for match state — a shot taken
/// here and a shot taken by an opponent arrive by exactly the same path.
class SessionGate extends StatefulWidget {
  const SessionGate({required this.api, super.key});

  final PoolApi api;

  @override
  State<SessionGate> createState() => _SessionGateState();
}

class _SessionGateState extends State<SessionGate> {
  static const _storage = SessionStorage();

  /// A live connection and a retry timer: resources with lifetimes, which is
  /// the only reason these are fields rather than values.
  StreamSubscription<play.SubscribeResponse>? _events;
  Timer? _retry;
  var _closing = false;

  Session? _session;
  Object? _failure;

  @override
  void initState() {
    super.initState();
    unawaited(_begin());
  }

  @override
  void dispose() {
    _closing = true;
    _retry?.cancel();
    unawaited(_events?.cancel());
    super.dispose();
  }

  Future<void> _begin() async {
    try {
      final session = _storage.load() ?? await _mint();
      if (!mounted) {
        return;
      }
      setState(() => _session = session);
      context.fire(sessionChanged, session);
      await _refresh(session);
      _listen(session);
    } on Object catch (error) {
      if (mounted) {
        setState(() => _failure = error);
      }
    }
  }

  Future<Session> _mint() async {
    final minted = await widget.api.mint();
    final session = Session(token: minted.token, publicId: minted.publicId);
    _storage.save(session);
    return session;
  }

  /// The one-shot fetches that fill in what the subscription does not: the
  /// friends list, and finished matches.
  Future<void> _refresh(Session session) async {
    final friendList = await widget.api.listFriends(session.token);
    final matchList = await widget.api.listMatches(
      session.token,
      includeFinished: true,
    );
    if (!mounted) {
      return;
    }
    context
      ..fire(friendsReplaced, friendList.friends)
      ..fire(matchesReplaced, matchList.matches);
  }

  void _listen(Session session) {
    _events = widget.api
        .subscribe(session.token)
        .listen(
          (event) {
            if (!mounted) {
              return;
            }
            switch (event.whichEvent()) {
              case play.SubscribeResponse_Event.matchUpdated:
                _noteMatch(session, event.matchUpdated);
              case play.SubscribeResponse_Event.shotPlayed:
                context
                  ..fire(matchObserved, event.shotPlayed.after)
                  ..fire(shotPlayed, event.shotPlayed);
              case play.SubscribeResponse_Event.presence:
                context.fire(presenceObserved, event.presence);
              case play.SubscribeResponse_Event.ready:
                context.fire(connectionChanged, true);
              case play.SubscribeResponse_Event.notSet:
                // A keepalive, so intermediaries do not reap a
                // connection waiting on the opponent's next move.
                break;
            }
          },
          onError: (Object _) => _reconnect(session),
          onDone: () => _reconnect(session),
          cancelOnError: true,
        );
  }

  /// Record a match, and refresh the friends list when it is one we have not
  /// seen.
  ///
  /// Being challenged is how you learn that somebody exists, and friendship is
  /// mutual — but the list itself is fetched rather than pushed, so a new
  /// opponent would otherwise not appear until the next launch.
  void _noteMatch(Session session, pb.MatchView match) {
    final known = Caffeine.of(
      context,
    ).read(matches).any((m) => m.matchId == match.matchId);
    context.fire(matchObserved, match);
    if (!known) {
      unawaited(
        widget.api
            .listFriends(session.token)
            .then((list) {
              if (mounted) {
                context.fire(friendsReplaced, list.friends);
              }
            })
            .catchError((Object _) {}),
      );
    }
  }

  /// Reconnect with a fixed delay. Re-subscribing replays current state, so
  /// there is nothing to reconcile and no missed-event window to worry about.
  void _reconnect(Session session) {
    if (_closing || !mounted) {
      return;
    }
    context.fire(connectionChanged, false);
    _retry?.cancel();
    _retry = Timer(const Duration(seconds: 3), () {
      if (_closing || !mounted) {
        return;
      }
      unawaited(_refresh(session).catchError((Object _) {}));
      _listen(session);
    });
  }

  @override
  Widget build(BuildContext context) {
    final failure = _failure;
    if (failure != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              "Could not reach the table.\n\n$failure",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      );
    }
    final session = _session;
    if (session == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }
    return HomeScreen(api: widget.api, session: session);
  }
}
