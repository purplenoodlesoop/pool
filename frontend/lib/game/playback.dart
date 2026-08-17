import "dart:math" as math;
import "dart:ui" show Offset;

import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;

part "playback.freezed.dart";

/// Replaying a shot from its analytic segments.
///
/// The server sends each ball's motion as pieces over which acceleration is
/// constant, so a position is a polynomial evaluation rather than a sampled
/// frame:
///
///     p(t) = p0 + v0*dt + a*dt*dt/2
///
/// This is why the client performs no physics, and why playback is correct at
/// any refresh rate — 60 Hz, 120 Hz, or a scrub bar — from a payload an order
/// of magnitude smaller than sampled frames would need.
///
/// Nothing here mutates. A trajectory is a value, a playback position is a
/// value, and advancing the clock is a function from one position to the
/// next, which is what lets the whole of playback be exercised without a
/// running game.
@freezed
abstract class Trajectory with _$Trajectory {
  const Trajectory._();

  const factory Trajectory({
    required Map<int, List<pb.Segment>> tracks,
    required List<pb.Event> events,
    required double duration,
  }) = _Trajectory;

  factory Trajectory.fromResult(pb.ShotResult result) {
    final tracks = <int, List<pb.Segment>>{};
    for (final segment in result.segments) {
      tracks.putIfAbsent(segment.ball, () => <pb.Segment>[]).add(segment);
    }
    return Trajectory(
      tracks: Map<int, List<pb.Segment>>.unmodifiable(<int, List<pb.Segment>>{
        for (final MapEntry<int, List<pb.Segment>> entry in tracks.entries)
          entry.key: List<pb.Segment>.unmodifiable(
            entry.value..sort((a, b) => a.tStart.compareTo(b.tStart)),
          ),
      }),
      events: List<pb.Event>.unmodifiable(
        List<pb.Event>.of(result.events)..sort((a, b) => a.t.compareTo(b.t)),
      ),
      duration: result.duration,
    );
  }

  Iterable<int> get balls => tracks.keys;

  /// The segment governing a ball at time [t], or null if it has none.
  pb.Segment? segmentAt(int ball, double t) {
    final segments = tracks[ball];
    if (segments == null || segments.isEmpty) {
      return null;
    }
    if (t <= segments.first.tStart) {
      return segments.first;
    }
    if (t >= segments.last.tEnd) {
      return segments.last;
    }
    var low = 0;
    var high = segments.length - 1;
    while (low <= high) {
      final mid = (low + high) ~/ 2;
      final candidate = segments[mid];
      if (t < candidate.tStart) {
        high = mid - 1;
      } else if (t > candidate.tEnd) {
        low = mid + 1;
      } else {
        return candidate;
      }
    }
    return segments.last;
  }

  /// Where a ball is at time [t].
  Offset? positionAt(int ball, double t) {
    final segment = segmentAt(ball, t);
    if (segment == null) {
      return null;
    }
    final dt = _localTime(segment, t);
    return Offset(
      segment.p0.x + segment.v0.x * dt + segment.a.x * dt * dt / 2,
      segment.p0.y + segment.v0.y * dt + segment.a.y * dt * dt / 2,
    );
  }

  bool isPocketedAt(int ball, double t) =>
      segmentAt(ball, t)?.state == pb.MotionState.MOTION_STATE_POCKETED;

  /// Angular velocity at time [t], used to turn the ball for rendering.
  ({double x, double y, double z}) spinAt(int ball, double t) {
    final segment = segmentAt(ball, t);
    if (segment == null) {
      return (x: 0, y: 0, z: 0);
    }
    final dt = _localTime(segment, t);
    return (
      x: segment.w0.x + segment.alpha.x * dt,
      y: segment.w0.y + segment.alpha.y * dt,
      z: segment.w0.z + segment.alpha.z * dt,
    );
  }

  static double _localTime(pb.Segment segment, double t) =>
      (t - segment.tStart).clamp(0, segment.tEnd - segment.tStart);
}

/// A ball's rotation, as a unit quaternion.
///
/// Only ever used to decide where the stripe and the number have got to, so it
/// is stepped per frame and renormalised rather than solved exactly. Rotating
/// returns a new value; nothing is turned in place.
@freezed
abstract class BallRotation with _$BallRotation {
  const BallRotation._();

  const factory BallRotation({
    @Default(1.0) double w,
    @Default(0.0) double x,
    @Default(0.0) double y,
    @Default(0.0) double z,
  }) = _BallRotation;

  /// One step of `q' = q + 0.5 * omega * q * dt`, renormalised.
  BallRotation stepped({
    required double wx,
    required double wy,
    required double wz,
    required double dt,
  }) {
    final nw = w + 0.5 * dt * -(wx * x + wy * y + wz * z);
    final nx = x + 0.5 * dt * (wx * w + wy * z - wz * y);
    final ny = y + 0.5 * dt * (wy * w + wz * x - wx * z);
    final nz = z + 0.5 * dt * (wz * w + wx * y - wy * x);
    final norm = math.sqrt(nw * nw + nx * nx + ny * ny + nz * nz);
    if (norm == 0) {
      return const BallRotation();
    }
    return BallRotation(w: nw / norm, x: nx / norm, y: ny / norm, z: nz / norm);
  }

  /// Rotate a point on the ball's surface into world space.
  ///
  /// The table is drawn from directly above, so the returned z says whether a
  /// feature has turned to the far side of the ball, and x and y place it on
  /// the visible disc.
  ({double x, double y, double z}) rotate(double vx, double vy, double vz) {
    final tx = 2 * (y * vz - z * vy);
    final ty = 2 * (z * vx - x * vz);
    final tz = 2 * (x * vy - y * vx);
    return (
      x: vx + w * tx + (y * tz - z * ty),
      y: vy + w * ty + (z * tx - x * tz),
      z: vz + w * tz + (x * ty - y * tx),
    );
  }
}

/// A position within a trajectory: the clock, and how far each ball has
/// turned. Advancing produces a new one.
@freezed
abstract class Playback with _$Playback {
  const Playback._();

  const factory Playback({
    required Trajectory trajectory,
    required double elapsed,
    required Map<int, BallRotation> orientations,

    /// How many events have already been handed to the caller. Kept so that
    /// advancing stays a pure function of the previous position.
    required int eventCursor,
  }) = _Playback;

  factory Playback.start(Trajectory trajectory) => Playback(
    trajectory: trajectory,
    elapsed: 0,
    orientations: Map<int, BallRotation>.unmodifiable(<int, BallRotation>{
      for (final int ball in trajectory.balls) ball: const BallRotation(),
    }),
    eventCursor: 0,
  );

  bool get finished => elapsed >= trajectory.duration;

  /// The next position, together with the events crossed getting there so the
  /// caller can play their sounds.
  ({Playback next, List<pb.Event> crossed}) advance(double dt) {
    final now = elapsed + dt;

    final turned = <int, BallRotation>{
      for (final MapEntry<int, BallRotation> entry in orientations.entries)
        entry.key: () {
          final spin = trajectory.spinAt(entry.key, now);
          return entry.value.stepped(
            wx: spin.x,
            wy: spin.y,
            wz: spin.z,
            dt: dt,
          );
        }(),
    };

    var cursor = eventCursor;
    final crossed = <pb.Event>[];
    while (cursor < trajectory.events.length &&
        trajectory.events[cursor].t <= now) {
      crossed.add(trajectory.events[cursor]);
      cursor += 1;
    }

    return (
      next: copyWith(
        elapsed: now,
        orientations: Map<int, BallRotation>.unmodifiable(turned),
        eventCursor: cursor,
      ),
      crossed: List<pb.Event>.unmodifiable(crossed),
    );
  }

  Offset? positionOf(int ball) => trajectory.positionAt(ball, elapsed);

  bool isPocketed(int ball) => trajectory.isPocketedAt(ball, elapsed);

  BallRotation orientationOf(int ball) =>
      orientations[ball] ?? const BallRotation();
}
