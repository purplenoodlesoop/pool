import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;

/// Arithmetic over the match list.
///
/// Kept apart from the store that holds that list because the store reaches
/// the server, and reaching the server means importing a transport that only
/// exists in a browser — which would put this out of reach of every test that
/// does not start one.

/// How many unfinished matches are waiting on [me], by opponent.
///
/// Counted from the list the player is looking at, rather than sent alongside
/// it. The server can answer this too, from the same matches, but then there
/// are two answers and they drift: nothing re-fetches a friend list, so the
/// count went on claiming a game was waiting for hours after it had been won,
/// on a lobby that was showing no games at all.
Map<String, int> tallyAwaiting(Iterable<pb.MatchView> all, String me) {
  final tally = <String, int>{};
  for (final match in all) {
    final playing =
        match.phase != pb.MatchPhase.MATCH_PHASE_FINISHED &&
        match.phase != pb.MatchPhase.MATCH_PHASE_DISMISSED;
    if (playing && match.turn == me) {
      tally[match.opponent] = (tally[match.opponent] ?? 0) + 1;
    }
  }
  return Map<String, int>.unmodifiable(tally);
}
