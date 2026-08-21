import "package:flutter_test/flutter_test.dart";
import "package:pool_app/game/pool_game.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;

/// A shot lasting [seconds] with one ball that does nothing, and one contact
/// partway through so there is a sound to play or to skip.
pb.ShotResult _shot(double seconds) => pb.ShotResult(
  duration: seconds,
  segments: <pb.Segment>[
    pb.Segment(
      ball: 0,
      tStart: 0,
      tEnd: seconds,
      state: pb.MotionState.MOTION_STATE_ROLLING,
      p0: pb.Vec2(x: 0.6, y: 0.6),
      v0: pb.Vec2(x: 0, y: 0),
      a: pb.Vec2(x: 0, y: 0),
      w0: pb.Vec3(x: 0, y: 0, z: 0),
      alpha: pb.Vec3(x: 0, y: 0, z: 0),
    ),
  ],
  events: <pb.Event>[
    pb.Event(
      t: seconds / 2,
      kind: pb.EventKind.EVENT_KIND_BALL_BALL,
      balls: <int>[0, 1],
      energy: 1,
    ),
  ],
);

void main() {
  group("a shot's position is the clock's, not the frames'", () {
    late DateTime clock;
    late List<pb.Event> played;
    late int settled;
    late PoolGame game;

    setUp(() {
      clock = DateTime(2026);
      played = <pb.Event>[];
      settled = 0;
      game = PoolGame(
        onShotEvents: played.addAll,
        onShotFinished: () => settled++,
        now: () => clock,
      );
    });

    void tick(Duration by) {
      clock = clock.add(by);
      game.update(by.inMicroseconds / 1e6);
    }

    test("plays out, and reports itself finished, when frames keep coming", () {
      game.playShot(_shot(1));
      expect(game.isAnimating, isTrue);
      for (var frame = 0; frame < 80; frame++) {
        tick(const Duration(milliseconds: 16));
      }
      expect(settled, 1, reason: "the shot must report itself over");
      expect(game.isAnimating, isFalse);
      expect(played, isNotEmpty, reason: "its contacts must be heard");
    });

    test("finishes across a gap in which no frame was ever painted", () {
      // A phone in a pocket: the shot arrives, the page stops being painted,
      // and the next frame is minutes later. Summing frame deltas would leave
      // this shot mid-flight forever, which holds the table on the state
      // before it and refuses every attempt to aim.
      game.playShot(_shot(7));
      tick(const Duration(minutes: 4));
      expect(settled, 1, reason: "a shot cannot outlive its own duration");
      expect(game.isAnimating, isFalse);
    });

    test("says nothing about contacts nobody was there to hear", () {
      game.playShot(_shot(7));
      tick(const Duration(minutes: 4));
      expect(played, isEmpty);
    });

    test("does not advance faster than the clock", () {
      game.playShot(_shot(5));
      // Frames arrive, but no time passes. Nothing should move.
      for (var frame = 0; frame < 50; frame++) {
        game.update(1);
      }
      expect(settled, 0);
      expect(game.isAnimating, isTrue);
    });
  });
}
