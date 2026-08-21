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

    test("a small correction still turns it, and is not rounded away", () {
      // The size of a real adjustment: a centimetre of table, a few pixels on
      // a phone. A guard on release used to hand back the angle from a tenth
      // of a second earlier whenever the recent turn was under three degrees —
      // which is every careful correction a player makes, so the aim froze at
      // whatever a fast sweep had last left it at.
      final from = _at(pivot, 0, 0.5);
      final turn = sweptBy(
        pivot: pivot,
        from: from,
        to: from + const Offset(0, 0.01),
      );
      expect(turn.abs(), greaterThan(0));
      expect(turn.abs(), lessThan(0.05), reason: "and it stays a small one");
    });

    test("small corrections accumulate instead of cancelling", () {
      var angle = 0.0;
      var from = _at(pivot, 0, 0.5);
      for (var nudge = 0; nudge < 20; nudge++) {
        final to = from + const Offset(0, 0.01);
        angle += sweptBy(pivot: pivot, from: from, to: to);
        from = to;
      }
      expect(angle.abs(), greaterThan(0.3), reason: "twenty nudges are a turn");
    });

    test("the cue ball itself is not an arm to swing on", () {
      expect(
        sweptBy(pivot: pivot, from: pivot, to: pivot + const Offset(0, 0.01)),
        0,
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
