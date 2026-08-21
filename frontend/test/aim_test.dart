import "dart:math" as math;
import "package:flutter_test/flutter_test.dart";
import "package:pool_app/game/aim.dart";

/// Where a bearing of [radians] at [reach] metres from the ball puts a finger.
Offset _at(Offset pivot, double radians, double reach) =>
    pivot + Offset(math.cos(radians) * reach, math.sin(radians) * reach);

void main() {
  const pivot = Offset(0.635, 0.635);

  group("a drag turns the cue by what it travels around the ball", () {
    test("out at a comfortable arm, the cue follows the finger exactly", () {
      // Two points on a circle a quarter-turn apart, walked in small steps:
      // the cue should come round by that quarter turn.
      const reach = 0.6;
      var turned = 0.0;
      var from = _at(pivot, 0, reach);
      for (var step = 1; step <= 90; step++) {
        final to = _at(pivot, step * math.pi / 180, reach);
        turned += sweptBy(pivot: pivot, from: from, to: to);
        from = to;
      }
      expect(turned, closeTo(math.pi / 2, 0.02));
    });

    test("a drag that goes nowhere turns the cue nowhere", () {
      final spot = _at(pivot, 1.1, 0.5);
      expect(sweptBy(pivot: pivot, from: spot, to: spot), 0);
    });

    test("turns the other way when dragged the other way", () {
      final from = _at(pivot, 0, 0.5);
      final up = _at(pivot, 0.1, 0.5);
      final down = _at(pivot, -0.1, 0.5);
      expect(sweptBy(pivot: pivot, from: from, to: up), greaterThan(0));
      expect(sweptBy(pivot: pivot, from: from, to: down), lessThan(0));
    });

    test("is damped rather than wild when it starts on top of the ball", () {
      // The same tangential travel, once at arm's length and once right on the
      // ball. Ungoverned, the second would swing the cue through most of a
      // turn for a movement of a few pixels — which is why aiming with a thumb
      // was unusable.
      const travel = 0.02;
      final farFrom = _at(pivot, 0, 0.6);
      final far = sweptBy(
        pivot: pivot,
        from: farFrom,
        to: farFrom + const Offset(0, travel),
      );
      final closeFrom = _at(pivot, 0, 0.01);
      final close = sweptBy(
        pivot: pivot,
        from: closeFrom,
        to: closeFrom + const Offset(0, travel),
      );
      expect(close.abs(), lessThan(0.1), reason: "must not snap round");
      expect(close.abs(), greaterThan(far.abs()), reason: "still responsive");
      expect(close.abs(), closeTo(travel / minArm, 1e-6));
    });

    test("the cue ball itself is not an arm to swing on", () {
      expect(
        sweptBy(pivot: pivot, from: pivot, to: pivot + const Offset(0, 0.01)),
        0,
      );
    });
  });

  group("what a finished drag leaves the cue pointing at", () {
    const pivot = Offset(0.635, 0.635);
    final spot = _at(pivot, 0.4, 0.5);

    double after({
      required double travelled,
      required List<AimSample> trail,
      double angle = 1.0,
      int nowMs = 10000,
    }) => aimAfterDrag(
      angle: angle,
      travelled: travelled,
      from: spot,
      pivot: pivot,
      trail: trail,
      nowMs: nowMs,
    );

    test("a touch that went nowhere points the cue at itself", () {
      expect(
        after(travelled: 0, trail: <AimSample>[]),
        closeTo(0.4, 1e-9),
      );
    });

    test("however long it was held for", () {
      // The regression this replaced: a tap was only a tap if it took under
      // 400 ms, so a deliberate one did nothing whatsoever and left the cue
      // wherever it last pointed — straight up the table, at the start of a
      // match. Pointing is not a race.
      expect(
        after(
          travelled: 0,
          trail: <AimSample>[const AimSample(atMs: 0, angle: 1.0)],
          nowMs: 30000,
        ),
        closeTo(0.4, 1e-9),
      );
    });

    test("a finger resting on the ball itself points nowhere", () {
      expect(
        aimAfterDrag(
          angle: 1.0,
          travelled: 0,
          from: pivot,
          pivot: pivot,
          trail: <AimSample>[],
          nowMs: 10000,
        ),
        1.0,
      );
    });

    test("a small last-moment turn is given back", () {
      // The fingertip rolled as it left: the cue is a hair off where it was
      // being held a moment ago, and where it was being held is what was meant.
      final aimed = after(
        travelled: 0.4,
        angle: 1.02,
        trail: <AimSample>[
          const AimSample(atMs: 9000, angle: 1.0),
          const AimSample(atMs: 9950, angle: 1.02),
        ],
      );
      expect(aimed, closeTo(1.0, 1e-9));
    });

    test("a genuine sweep is not", () {
      // Lifting mid-sweep meant the sweep. Taking it back would fight the
      // player rather than help them.
      final aimed = after(
        travelled: 0.4,
        angle: 2.0,
        trail: <AimSample>[const AimSample(atMs: 9000, angle: 1.0)],
      );
      expect(aimed, 2.0);
    });

    test("a drag too brief to have a history keeps what it swung to", () {
      expect(
        after(
          travelled: 0.4,
          angle: 1.4,
          trail: <AimSample>[const AimSample(atMs: 9990, angle: 1.0)],
        ),
        1.4,
      );
    });
  });

  group("an accumulated angle stays inside one turn", () {
    test("folds past half a turn", () {
      expect(wrappedAngle(math.pi + 0.1), closeTo(-math.pi + 0.1, 1e-9));
      expect(wrappedAngle(-math.pi - 0.1), closeTo(math.pi - 0.1, 1e-9));
    });

    test("leaves an angle already inside one alone", () {
      expect(wrappedAngle(1.2), closeTo(1.2, 1e-9));
      expect(wrappedAngle(-1.2), closeTo(-1.2, 1e-9));
    });

    test("a difference across the fold is small, not most of a turn", () {
      // A cue lying along the -x axis, nudged. Measured naively this reads as
      // 6.28 radians of movement and the lift guard never fires.
      final drift = wrappedAngle(3.14 - -3.14);
      expect(drift.abs(), lessThan(0.01));
    });

    test("survives being wound round many times", () {
      var angle = 0.0;
      for (var turn = 0; turn < 500; turn++) {
        angle = wrappedAngle(angle + 1.0);
      }
      expect(angle.abs(), lessThanOrEqualTo(math.pi));
    });
  });
}
