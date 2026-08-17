import "package:caffeine/caffeine.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/gen/pool/v1/play.pb.dart" as play;
import "package:pool_app/state/session.dart";

/// Application state.
///
/// Every store holds an immutable value and every handler yields a new one;
/// nothing is edited in place. The subscription stream is the only source of
/// truth for match state — a shot taken here and a shot taken by the opponent
/// arrive by exactly the same path, so there is no second code path to keep
/// in step.

const sessionChanged = Event<Session?>(debugLabel: "sessionChanged");

/// A whole match, as the server last described it. Match views arrive
/// complete rather than as deltas, so applying one is a replacement.
const matchObserved = Event<pb.MatchView>(debugLabel: "matchObserved");

const matchesReplaced = Event<List<pb.MatchView>>(
  debugLabel: "matchesReplaced",
);

const friendsReplaced = Event<List<lobby.Friend>>(
  debugLabel: "friendsReplaced",
);

/// A shot somebody took, with its trajectory. Consumed by whichever match
/// screen is open; ignored otherwise.
const shotPlayed = Event<play.ShotPlayed>(debugLabel: "shotPlayed");

/// The opponent moving their cue. Lossy and cosmetic.
const presenceObserved = Event<play.Presence>(debugLabel: "presenceObserved");

/// Whether the subscription is currently established. Drives the connection
/// dot rather than any game logic — play is unaffected by being offline
/// except that shots cannot be sent.
const connectionChanged = Event<bool>(debugLabel: "connectionChanged");

final session = Store<Session?>.accum((ctx) {
  ctx.on(sessionChanged, (next) async* {
    yield next;
  });
  return null;
}, debugLabel: "session");

final matches = Store<List<pb.MatchView>>.accum((ctx) {
  ctx
    ..on(matchesReplaced, (all) async* {
      yield List<pb.MatchView>.unmodifiable(_sorted(all));
    })
    ..on(matchObserved, (one) async* {
      yield List<pb.MatchView>.unmodifiable(_sorted(_upsert(ctx.current, one)));
    });
  return const <pb.MatchView>[];
}, debugLabel: "matches");

final friends = Store<List<lobby.Friend>>.accum((ctx) {
  ctx.on(friendsReplaced, (all) async* {
    yield List<lobby.Friend>.unmodifiable(all);
  });
  return const <lobby.Friend>[];
}, debugLabel: "friends");

final connected = Store<bool>.accum((ctx) {
  ctx.on(connectionChanged, (up) async* {
    yield up;
  });
  return false;
}, debugLabel: "connected");

/// Matches still being played, most recently touched first.
final liveMatches = Store<List<pb.MatchView>>.derive(
  (source) => List<pb.MatchView>.unmodifiable(
    source
        .read(matches)
        .where(
          (m) =>
              m.phase != pb.MatchPhase.MATCH_PHASE_FINISHED &&
              m.phase != pb.MatchPhase.MATCH_PHASE_DISMISSED,
        ),
  ),
  debugLabel: "liveMatches",
);

/// Matches waiting on this player. The count the home screen leads with,
/// because it is the only thing a player actually needs to know on opening
/// the app.
final yourTurn = Store<List<pb.MatchView>>.derive((source) {
  final current = source.read(session);
  if (current == null) {
    return const <pb.MatchView>[];
  }
  return List<pb.MatchView>.unmodifiable(
    source.read(liveMatches).where((m) => m.turn == current.publicId),
  );
}, debugLabel: "yourTurn");

List<pb.MatchView> _upsert(List<pb.MatchView> current, pb.MatchView one) {
  final index = current.indexWhere((m) => m.matchId == one.matchId);
  if (index < 0) {
    return <pb.MatchView>[...current, one];
  }
  return <pb.MatchView>[
    ...current.take(index),
    one,
    ...current.skip(index + 1),
  ];
}

List<pb.MatchView> _sorted(Iterable<pb.MatchView> all) =>
    List<pb.MatchView>.of(all)
      ..sort((a, b) => b.updatedAtMs.compareTo(a.updatedAtMs));
