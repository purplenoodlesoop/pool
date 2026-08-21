import "dart:math" as math;
import "dart:ui" as ui;

import "package:flame/game.dart";
import "package:flutter/material.dart";
import "package:pool_app/game/aim.dart";
import "package:pool_app/game/playback.dart";
import "package:pool_app/game/table_geometry.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/play.pb.dart" as play;

/// The table, drawn from directly above and lit from one fixed direction.
///
/// Flat-2D would read as a diagram; the depth cues here are what make it read
/// as a table. Balls are shaded as spheres and cast a contact shadow, the
/// rails are bevelled, the pockets are cut into the slate, and the cue is
/// foreshortened. There is no perspective camera: an orthographic view keeps
/// the geometry honest, so what a player aims at is exactly what they hit.
class PoolGame extends FlameGame {
  PoolGame({
    required this.onShotEvents,
    required this.onShotFinished,
    DateTime Function() now = DateTime.now,
  }) : _now = now,
       _numerals = _buildNumerals();

  /// The clock a shot's position is read against. Injectable because the
  /// interesting cases are the ones where wall time and frame time disagree,
  /// and those cannot be reproduced by waiting.
  final DateTime Function() _now;

  /// Called with the events crossed in a frame, so the caller can play them.
  final void Function(List<pb.Event> events) onShotEvents;

  /// Called once when a shot's animation has run out.
  final void Function() onShotFinished;

  /// Pre-rendered ball numbers. Laid out once rather than per frame: text
  /// layout is the single most expensive thing that could happen in a render
  /// loop, and there are only fifteen of them.
  final Map<int, TextPainter> _numerals;

  /// The table at rest, as the server last described it.
  pb.MatchView? _view;

  /// A shot in flight. Immutable; each frame swaps in the next position.
  Playback? _playback;

  var _aim = const Aim();
  var _aiming = false;
  var _yourTurn = false;
  play.Presence? presence;

  /// Where the player is dragging the cue ball, while they have ball in hand.
  ui.Offset? placing;

  void showMatch(pb.MatchView view, {required bool yourTurn}) {
    // A spent playback is held until the state it produced arrives, so the
    // table cannot flick back to where the balls started for the one frame
    // between the last step of a shot and the rebuild that reveals its
    // outcome.
    if (!identical(view, _view) && (_playback?.finished ?? false)) {
      _playback = null;
    }
    _view = view;
    _yourTurn = yourTurn;
  }

  void playShot(pb.ShotResult result) {
    _playback = Playback.start(Trajectory.fromResult(result));
    _playbackSince = _now();
    presence = null;
  }

  void setAim(Aim aim, {required bool aiming}) {
    _aim = aim;
    _aiming = aiming;
  }

  /// Whether balls are still rolling. A playback that has run out stays put
  /// until its outcome is shown, and by then it is no longer an animation.
  bool get isAnimating => !(_playback?.finished ?? true);

  /// The longest slice of a shot one frame may advance, and how far behind the
  /// clock a shot may fall before it stops being caught up and is simply
  /// resynchronised.
  ///
  /// A shot's position is wall-clock, not the sum of the frames the browser
  /// happened to hand over. A hidden window is not painted and then delivers
  /// one enormous frame; a phone in a pocket delivers none at all. Summing
  /// frames means a shot nobody watched never reaches its end — and a shot
  /// that never ends leaves the table rolling, which is a table that refuses
  /// to be aimed, with a cue still pointing wherever it last did.
  ///
  /// So: catch up smoothly through a hitch, and jump outright past an absence.
  /// The time really did pass, and a shot that resolved while the phone was in
  /// a pocket is not something to replay — it is something to have missed.
  static const _maxStep = 1 / 20;
  static const _resyncAfter = 1.5;

  /// When the shot now playing was started, by the clock.
  DateTime? _playbackSince;

  /// The projection in force, for hit-testing from the widget layer. Both
  /// sides must agree or aiming drifts from the felt.
  TableProjection get projection => TableProjection.fit(
    Rect.fromLTWH(0, 0, size.x, size.y),
    railMetres: _railMetres,
  );

  static const _railMetres = 0.055;

  @override
  Color backgroundColor() => const Color(0xFF0D1B14);

  @override
  void update(double dt) {
    super.update(dt);
    final current = _playback;
    final since = _playbackSince;
    if (current == null || since == null || current.finished) {
      return;
    }
    // Where the shot ought to be, against where it is.
    final clock = _now().difference(since).inMicroseconds / 1e6;
    final behind = clock - current.elapsed;
    if (behind <= 0) {
      return;
    }
    final resyncing = behind > _resyncAfter;
    final stepped = current.advance(
      resyncing ? behind : math.min(behind, _maxStep),
    );
    // Contacts crossed while nobody was looking are not played: a shot that
    // resolved in a pocket comes back as one silent jump, not as every
    // collision it ever made arriving at once.
    if (!resyncing && stepped.crossed.isNotEmpty) {
      onShotEvents(stepped.crossed);
    }
    _playback = stepped.next;
    if (stepped.next.finished) {
      onShotFinished();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final p = projection;
    _paintRails(canvas, p);
    _paintFelt(canvas, p);
    _paintPockets(canvas, p);

    final view = _view;
    if (view == null) {
      return;
    }

    if (view.ballInHand && view.behindHeadString && _yourTurn && !isAnimating) {
      _paintHeadString(canvas, p);
    }

    final positions = _currentPositions(view);

    if (_aiming && _yourTurn && !isAnimating) {
      _paintAim(canvas, p, positions);
    }
    final opponentCue = presence;
    if (opponentCue != null && !_yourTurn && !isAnimating) {
      _paintOpponentCue(canvas, p, positions, opponentCue);
    }

    for (final entry in positions.entries) {
      _paintBall(canvas, p, entry.key, entry.value);
    }

    if (_aiming && _yourTurn && !isAnimating) {
      _paintCue(canvas, p, positions);
    }
  }

  /// Ball positions for this frame: from the shot in flight if there is one,
  /// otherwise from the resting state the server sent.
  Map<int, ui.Offset> _currentPositions(pb.MatchView view) {
    final current = _playback;
    final result = <int, ui.Offset>{};
    for (final ball in view.table.balls) {
      if (current != null) {
        if (current.isPocketed(ball.ball)) {
          continue;
        }
        final live = current.positionOf(ball.ball);
        if (live != null) {
          result[ball.ball] = live;
          continue;
        }
      }
      if (ball.pocketed) {
        continue;
      }
      result[ball.ball] = ui.Offset(ball.pos.x, ball.pos.y);
    }
    final held = placing;
    if (held != null && !isAnimating) {
      result[0] = held;
    } else if (!result.containsKey(0) &&
        view.ballInHand &&
        _yourTurn &&
        !isAnimating) {
      // Scratched: the ball is out of play until it is placed. Draw it at the
      // spot the server would give it anyway, because a player who cannot see
      // their cue ball can neither move it nor aim with it.
      result[0] = cueBallOf(view, null);
    }
    return result;
  }

  // ── Table ────────────────────────────────────────────────────────────────

  void _paintFelt(Canvas canvas, TableProjection p) {
    final felt = Rect.fromPoints(
      p.toScreen(0, 0),
      p.toScreen(TableGeometry.width, TableGeometry.length),
    );
    canvas
      ..drawRect(
        felt,
        Paint()
          ..shader = ui.Gradient.radial(
            felt.topCenter + ui.Offset(0, felt.height * 0.35),
            felt.height * 0.75,
            <Color>[const Color(0xFF24593B), const Color(0xFF12301F)],
          ),
      )
      // The cloth catches a little light from the same direction as everything
      // else, which stops the felt reading as flat paper.
      ..drawRect(
        felt,
        Paint()
          ..shader = ui.Gradient.linear(felt.topLeft, felt.bottomRight, <Color>[
            const Color(0x14FFFFFF),
            const Color(0x00000000),
          ]),
      );
  }

  void _paintRails(Canvas canvas, TableProjection p) {
    final rail = p.metres(_railMetres);
    final felt = Rect.fromPoints(
      p.toScreen(0, 0),
      p.toScreen(TableGeometry.width, TableGeometry.length),
    );
    final outer = felt.inflate(rail);
    final frame = ui.RRect.fromRectAndRadius(
      outer,
      ui.Radius.circular(rail * 0.7),
    );
    canvas
      ..drawRRect(
        frame,
        Paint()
          ..shader = ui.Gradient.linear(
            outer.topLeft,
            outer.bottomRight,
            <Color>[const Color(0xFF5B3A22), const Color(0xFF2E1C10)],
          ),
      )
      // A bright bevel where the rail turns down to the cloth.
      ..drawRRect(
        ui.RRect.fromRectAndRadius(
          felt.inflate(rail * 0.18),
          ui.Radius.circular(rail * 0.2),
        ),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rail * 0.16
          ..color = const Color(0x38FFFFFF),
      )
      ..drawRect(
        felt,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rail * 0.10
          ..color = const Color(0x66000000),
      );
  }

  void _paintPockets(Canvas canvas, TableProjection p) {
    for (var i = 0; i < TableGeometry.pocketCentres.length; i++) {
      final centre = TableGeometry.pocketCentres[i];
      final screen = p.toScreen(centre.dx, centre.dy);
      final radius = p.metres(TableGeometry.pocketRadius(i));
      canvas
        ..drawCircle(
          screen,
          radius,
          Paint()
            ..shader = ui.Gradient.radial(
              screen.translate(-radius * 0.2, -radius * 0.2),
              radius,
              <Color>[const Color(0xFF000000), const Color(0xFF1A1A1A)],
            ),
        )
        // The lip, catching light on the far side of the cut.
        ..drawCircle(
          screen,
          radius,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = radius * 0.14
            ..color = const Color(0x40FFFFFF),
        );
    }
  }

  void _paintHeadString(Canvas canvas, TableProjection p) {
    final left = p.toScreen(0, TableGeometry.headString);
    final right = p.toScreen(TableGeometry.width, TableGeometry.headString);
    canvas.drawRect(
      Rect.fromPoints(p.toScreen(0, 0), right),
      Paint()..color = const Color(0x0DFFFFFF),
    );
    _dashedLine(canvas, left, right, const Color(0x59FFFFFF), 1.5);
  }

  // ── Balls ────────────────────────────────────────────────────────────────

  void _paintBall(Canvas canvas, TableProjection p, int id, ui.Offset world) {
    final centre = p.toScreen(world.dx, world.dy);
    final r = p.metres(TableGeometry.ballRadius);
    final orientation = _playback?.orientationOf(id) ?? const BallRotation();

    // Contact shadow, offset away from the light and softened.
    canvas.drawOval(
      Rect.fromCenter(
        center: centre.translate(r * 0.32, r * 0.42),
        width: r * 2.05,
        height: r * 1.75,
      ),
      Paint()
        ..color = const Color(0x59000000)
        ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 3),
    );

    final base = _ballColour(id);
    final striped = id >= 9 && id <= 15;
    final body = striped ? const Color(0xFFF3F0E6) : base;

    canvas
      ..drawCircle(
        centre,
        r,
        Paint()
          ..shader = ui.Gradient.radial(
            centre.translate(-r * 0.36, -r * 0.36),
            r * 1.45,
            <Color>[
              Color.lerp(body, Colors.white, 0.55) ?? body,
              body,
              Color.lerp(body, Colors.black, 0.55) ?? body,
            ],
            <double>[0, 0.42, 1],
          ),
      )
      ..save()
      ..clipPath(Path()..addOval(Rect.fromCircle(center: centre, radius: r)));
    if (striped) {
      _paintStripe(canvas, centre, r, base, orientation);
    }
    if (id != 0) {
      _paintNumeral(canvas, centre, r, id, orientation);
    }
    canvas
      ..restore()
      // Specular highlight: a small, soft ellipse where the light catches.
      ..drawOval(
        Rect.fromCenter(
          center: centre.translate(-r * 0.34, -r * 0.38),
          width: r * 0.62,
          height: r * 0.44,
        ),
        Paint()
          ..color = const Color(0x8CFFFFFF)
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 1.2),
      );
  }

  /// The band around a striped ball.
  ///
  /// The band's central great circle projects to an ellipse: full radius
  /// across the axis, squashed by the axis's vertical component along it. As
  /// the ball rolls the ellipse flattens and turns, which is what sells the
  /// rotation.
  void _paintStripe(
    Canvas canvas,
    ui.Offset centre,
    double r,
    Color colour,
    BallRotation orientation,
  ) {
    final axis = orientation.rotate(0, 1, 0);
    final planar = math.sqrt(axis.x * axis.x + axis.y * axis.y);
    if (planar < 1e-4) {
      // The band is face-on: it covers the whole visible disc.
      canvas.drawCircle(centre, r, Paint()..color = colour);
      return;
    }
    final angle = math.atan2(-axis.y, axis.x);
    canvas
      ..save()
      ..translate(centre.dx, centre.dy)
      ..rotate(angle)
      ..drawOval(
        Rect.fromCenter(
          center: ui.Offset.zero,
          width: r * 2 * axis.z.abs().clamp(0.06, 1.0) + r * 0.92,
          height: r * 2,
        ),
        Paint()..color = colour,
      )
      ..restore();
  }

  /// The number patch, carried around the ball as it rolls and disappearing
  /// when it turns to the far side.
  void _paintNumeral(
    Canvas canvas,
    ui.Offset centre,
    double r,
    int id,
    BallRotation orientation,
  ) {
    final pole = orientation.rotate(0, 0, 1);
    if (pole.z <= 0.05) {
      return;
    }
    final foreshorten = math.sqrt(pole.z);
    final at = centre.translate(pole.x * r * 0.72, -pole.y * r * 0.72);
    final patch = r * 0.46 * foreshorten;
    canvas.drawOval(
      Rect.fromCenter(
        center: at,
        width: patch * 2,
        height: patch * 2 * foreshorten,
      ),
      Paint()..color = const Color(0xFFF7F4EA),
    );
    final numeral = _numerals[id];
    if (numeral == null || foreshorten < 0.45) {
      return;
    }
    final scale = (patch * 1.5) / numeral.height;
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(scale, scale * foreshorten);
    numeral.paint(canvas, ui.Offset(-numeral.width / 2, -numeral.height / 2));
    canvas.restore();
  }

  // ── Aiming ───────────────────────────────────────────────────────────────

  void _paintAim(
    Canvas canvas,
    TableProjection p,
    Map<int, ui.Offset> positions,
  ) {
    final cue = positions[0];
    if (cue == null) {
      return;
    }
    final others = <int, ui.Offset>{
      for (final MapEntry<int, ui.Offset> e in positions.entries)
        if (e.key != 0) e.key: e.value,
    };
    final preview = previewShot(
      cueBall: cue,
      angle: _aim.angle,
      others: others,
    );

    final from = p.toScreen(cue.dx, cue.dy);
    final to = p.toScreen(preview.contact.dx, preview.contact.dy);
    _dashedLine(canvas, from, to, const Color(0x99FFFFFF), 2);

    final r = p.metres(TableGeometry.ballRadius);
    canvas.drawCircle(
      to,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = const Color(0x8AFFFFFF),
    );

    final departure = preview.objectDirection;
    if (departure != null) {
      final target = positions[preview.target] ?? preview.contact;
      final start = p.toScreen(target.dx, target.dy);
      final end = p.toScreen(
        target.dx + departure.dx * 0.16,
        target.dy + departure.dy * 0.16,
      );
      canvas.drawLine(
        start,
        end,
        Paint()
          ..strokeWidth = 2.4
          ..color = const Color(0xB3FFE08A)
          ..strokeCap = ui.StrokeCap.round,
      );
    }
  }

  void _paintCue(
    Canvas canvas,
    TableProjection p,
    Map<int, ui.Offset> positions,
  ) {
    final cue = positions[0];
    if (cue == null) {
      return;
    }
    _paintCueStick(
      canvas,
      p,
      cue,
      _aim.angle,
      pullBack: 0.05 + _aim.power * 0.18,
      opacity: 1,
    );
  }

  void _paintOpponentCue(
    Canvas canvas,
    TableProjection p,
    Map<int, ui.Offset> positions,
    play.Presence presence,
  ) {
    final cue = positions[0];
    if (cue == null) {
      return;
    }
    _paintCueStick(
      canvas,
      p,
      cue,
      presence.angle,
      pullBack: 0.05 + presence.power * 0.18,
      opacity: 0.45,
    );
  }

  /// The cue itself: tapered, shadowed, and set back from the ball by an
  /// amount that reads as how hard the shot will be.
  void _paintCueStick(
    Canvas canvas,
    TableProjection p,
    ui.Offset cueBall,
    double angle, {
    required double pullBack,
    required double opacity,
  }) {
    final direction = ui.Offset(math.cos(angle), math.sin(angle));
    final butt = cueBall - direction * (pullBack + 0.95);
    final tip = cueBall - direction * (pullBack + TableGeometry.ballRadius);
    final a = p.toScreen(butt.dx, butt.dy);
    final b = p.toScreen(tip.dx, tip.dy);

    canvas
      ..drawLine(
        a.translate(4, 5),
        b.translate(4, 5),
        Paint()
          ..strokeWidth = p.metres(0.016)
          ..color = Color.fromRGBO(0, 0, 0, 0.35 * opacity)
          ..strokeCap = ui.StrokeCap.round
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 2),
      )
      ..drawLine(
        a,
        b,
        Paint()
          ..strokeWidth = p.metres(0.015)
          ..shader = ui.Gradient.linear(a, b, <Color>[
            Color.fromRGBO(60, 36, 20, opacity),
            Color.fromRGBO(196, 154, 96, opacity),
          ])
          ..strokeCap = ui.StrokeCap.round,
      )
      ..drawCircle(
        b,
        p.metres(0.009),
        Paint()..color = Color.fromRGBO(70, 130, 180, opacity),
      );
  }

  void _dashedLine(
    Canvas canvas,
    ui.Offset from,
    ui.Offset to,
    Color colour,
    double width,
  ) {
    const double dash = 7;
    const double gap = 6;
    final total = (to - from).distance;
    if (total <= 0) {
      return;
    }
    final step = (to - from) / total;
    final paint = Paint()
      ..color = colour
      ..strokeWidth = width
      ..strokeCap = ui.StrokeCap.round;
    for (double d = 0; d < total; d += dash + gap) {
      final double end = math.min(d + dash, total);
      canvas.drawLine(from + step * d, from + step * end, paint);
    }
  }

  static Color _ballColour(int id) => switch (id) {
    0 => const Color(0xFFF7F4EA),
    1 || 9 => const Color(0xFFF2C230),
    2 || 10 => const Color(0xFF2A5CD8),
    3 || 11 => const Color(0xFFD8352A),
    4 || 12 => const Color(0xFF6B3FA0),
    5 || 13 => const Color(0xFFE8802A),
    6 || 14 => const Color(0xFF1E8449),
    7 || 15 => const Color(0xFF7B2D26),
    8 => const Color(0xFF121212),
    _ => const Color(0xFFF7F4EA),
  };

  static Map<int, TextPainter> _buildNumerals() => <int, TextPainter>{
    for (int i = 1; i <= 15; i++)
      i: (TextPainter(
        text: TextSpan(
          text: "$i",
          style: const TextStyle(
            color: Color(0xFF15130F),
            fontSize: 40,
            fontWeight: ui.FontWeight.w700,
            height: 1,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout()),
  };
}
