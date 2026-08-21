import "package:flutter_test/flutter_test.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/state/tally.dart";

pb.MatchView _match({
  required String opponent,
  required String turn,
  pb.MatchPhase phase = pb.MatchPhase.MATCH_PHASE_ASSIGNED,
}) => pb.MatchView(
  matchId: "$opponent-$turn-${phase.value}",
  opponent: opponent,
  turn: turn,
  phase: phase,
);

void main() {
  const me = "embellish-life-plating";

  group("what the friend list says is waiting on you", () {
    test("counts only matches it is your turn in", () {
      final tally = tallyAwaiting(<pb.MatchView>[
        _match(opponent: "ada", turn: me),
        _match(opponent: "bo", turn: "bo"),
      ], me);
      expect(tally["ada"], 1);
      expect(tally.containsKey("bo"), isFalse);
    });

    test("a game that is over is not waiting on anybody", () {
      // The bug this replaced: a count computed on the server and never
      // re-fetched went on claiming a game was waiting for hours after it had
      // been won, on a lobby showing no games at all.
      final tally = tallyAwaiting(<pb.MatchView>[
        _match(
          opponent: "ada",
          turn: me,
          phase: pb.MatchPhase.MATCH_PHASE_FINISHED,
        ),
        _match(
          opponent: "bo",
          turn: me,
          phase: pb.MatchPhase.MATCH_PHASE_DISMISSED,
        ),
      ], me);
      expect(tally, isEmpty);
    });

    test("adds up several games with the same person", () {
      final tally = tallyAwaiting(<pb.MatchView>[
        _match(opponent: "ada", turn: me),
        _match(
          opponent: "ada",
          turn: me,
          phase: pb.MatchPhase.MATCH_PHASE_OPEN,
        ),
        _match(opponent: "ada", turn: "ada"),
      ], me);
      expect(tally["ada"], 2);
    });

    test("an empty list is an empty tally, not a missing one", () {
      expect(tallyAwaiting(<pb.MatchView>[], me), isEmpty);
    });
  });
}
