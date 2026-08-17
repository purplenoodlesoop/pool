import "dart:math" as math;
import "dart:ui" show Offset;

import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/game/table_geometry.dart";

part "aim.freezed.dart";

/// How the player has the shot lined up.
///
/// A value, replaced wholesale as the player drags. Power and spin are
/// normalised exactly as the protocol expects them, so nothing has to be
/// rescaled on the way out.
@freezed
abstract class Aim with _$Aim {
  const Aim._();

  /// The defaults are the shot a player is offered before touching anything:
  /// straight up the table at a little over half power, struck in the centre.
  const factory Aim({
    /// Radians, measured from the +x axis, in table space.
    @Default(math.pi / 2) double angle,

    /// 0..1, scaled to the maximum cue speed by the server.
    @Default(0.55) double power,

    /// Contact point on the cue ball's face in units of the radius: x is side
    /// spin, y is follow when positive and draw when negative. Clamped to the
    /// miscue limit by the server, and to the same limit here so the puck
    /// cannot be dragged somewhere the shot will not honour.
    @Default(Offset.zero) Offset spin,
  }) = _Aim;

  static const miscueLimit = 0.5;

  Aim withAngle(double next) => copyWith(angle: next);

  Aim withPower(double next) => copyWith(power: next.clamp(0.0, 1.0));

  Aim withSpin(Offset next) {
    final magnitude = next.distance;
    return copyWith(
      spin: magnitude <= miscueLimit ? next : next * (miscueLimit / magnitude),
    );
  }

  Offset get direction => Offset(math.cos(angle), math.sin(angle));
}

/// What the aiming overlay draws.
///
/// Deliberately shallow: the ghost ball, the line to it, and the direction the
/// struck ball sets off in. Nothing further. With full spin physics in play, a
/// complete predicted path would be playing the game for the player — and it
/// would frequently be a lie, since the server's cushions and throw are not
/// modelled here at all.
@freezed
abstract class AimPreview with _$AimPreview {
  const factory AimPreview({
    /// Where the cue ball's centre is at the moment of contact.
    required Offset contact,

    /// The ball that would be struck, if any; null when the cue ball reaches
    /// a cushion first.
    required int? target,

    /// Unit vector along which the struck ball departs, along the line of
    /// centres. Null when nothing is struck.
    required Offset? objectDirection,
  }) = _AimPreview;
}

/// Cast the cue ball along the aim line and report the first thing it meets.
///
/// Pure geometry — a ray against circles and against the cushion lines. This
/// is not a simulation and makes no attempt to be: the server decides what
/// actually happens.
AimPreview previewShot({
  required Offset cueBall,
  required double angle,
  required Map<int, Offset> others,
}) {
  final direction = Offset(math.cos(angle), math.sin(angle));
  var bestDistance = _cushionDistance(cueBall, direction);
  int? bestBall;
  Offset? bestCentre;

  for (final entry in others.entries) {
    final hit = _ballDistance(cueBall, direction, entry.value);
    if (hit != null && hit < bestDistance) {
      bestDistance = hit;
      bestBall = entry.key;
      bestCentre = entry.value;
    }
  }

  final contact = cueBall + direction * bestDistance;
  if (bestBall == null || bestCentre == null) {
    return AimPreview(contact: contact, target: null, objectDirection: null);
  }
  final line = bestCentre - contact;
  final length = line.distance;
  return AimPreview(
    contact: contact,
    target: bestBall,
    objectDirection: length == 0 ? null : line / length,
  );
}

/// Distance along [direction] at which the cue ball's centre comes to rest
/// against another ball's, or null if it never does.
double? _ballDistance(Offset from, Offset direction, Offset centre) {
  const contactRadius = TableGeometry.ballDiameter;
  final toCentre = centre - from;
  final along = toCentre.dx * direction.dx + toCentre.dy * direction.dy;
  if (along <= 0) {
    return null;
  }
  final perpendicularSq = toCentre.distanceSquared - along * along;
  const radiusSq = contactRadius * contactRadius;
  if (perpendicularSq > radiusSq) {
    return null;
  }
  final back = math.sqrt(radiusSq - perpendicularSq);
  final hit = along - back;
  return hit > 0 ? hit : null;
}

/// Distance to the nearest cushion, measured to the cue ball's centre.
double _cushionDistance(Offset from, Offset direction) {
  const r = TableGeometry.ballRadius;
  var best = double.infinity;
  void consider(double numerator, double denominator) {
    if (denominator.abs() < 1e-9) {
      return;
    }
    final t = numerator / denominator;
    if (t > 0 && t < best) {
      best = t;
    }
  }

  consider(r - from.dx, direction.dx);
  consider(TableGeometry.width - r - from.dx, direction.dx);
  consider(r - from.dy, direction.dy);
  consider(TableGeometry.length - r - from.dy, direction.dy);
  return best.isFinite ? best : 0;
}
