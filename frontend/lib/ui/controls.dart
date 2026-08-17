import "dart:ui" as ui;

import "package:flutter/material.dart";
import "package:pool_app/game/aim.dart";
import "package:pool_app/theme.dart";

/// The three things a player sets before a shot, and the shot itself.
///
/// Aim is taken from the table — dragging on the felt — so it is not
/// repeated here. What is left needs a control each: where on the cue ball to
/// strike, how hard, and, for the eight alone, which pocket.
class ShotControls extends StatelessWidget {
  const ShotControls({
    required this.aim,
    required this.sending,
    required this.rolling,
    required this.eightIsTarget,
    required this.calledPocket,
    required this.onPower,
    required this.onSpin,
    required this.onCallPocket,
    required this.onShoot,
    super.key,
  });

  final Aim aim;
  final bool sending;

  /// Whether a shot is still playing out. Lining up the next one over the top
  /// of the balls that are deciding it is not a shot anyone means to take.
  final bool rolling;

  /// Only the eight is a called shot.
  final bool eightIsTarget;
  final int? calledPocket;

  final void Function(double power) onPower;
  final void Function(Offset spin) onSpin;
  final void Function(int? pocket) onCallPocket;
  final VoidCallback onShoot;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
    decoration: const BoxDecoration(
      color: feltRaised,
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (eightIsTarget) ...<Widget>[
          _PocketCaller(called: calledPocket, onCall: onCallPocket),
          const SizedBox(height: 12),
        ],
        Row(
          children: <Widget>[
            SpinPuck(spin: aim.spin, onSpin: onSpin),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text("POWER", style: Theme.of(context).textTheme.labelSmall),
                  SliderTheme(
                    data: SliderThemeData(
                      trackHeight: 8,
                      activeTrackColor: const Color(0xFF1E8449),
                      inactiveTrackColor: const Color(0xFF0E2417),
                      thumbColor: chalk,
                      overlayShape: SliderComponentShape.noOverlay,
                    ),
                    child: Slider(value: aim.power, onChanged: onPower),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed:
              sending || rolling || (eightIsTarget && calledPocket == null)
              ? null
              : onShoot,
          child: Text(
            rolling
                ? "rolling"
                : sending
                ? "shooting"
                : eightIsTarget && calledPocket == null
                ? "call a pocket"
                : "shoot",
          ),
        ),
      ],
    ),
  );
}

/// Where on the cue ball the tip lands.
///
/// The dot is the contact point in units of the ball's radius, which is
/// exactly what goes on the wire: up is follow, down is draw, sideways is
/// english. Dragging past the miscue limit is clamped rather than refused, so
/// the edge of the puck is the hardest legal spin.
class SpinPuck extends StatelessWidget {
  const SpinPuck({required this.spin, required this.onSpin, super.key});

  final Offset spin;
  final void Function(Offset spin) onSpin;

  static const double _size = 84;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onPanDown: (d) => _report(d.localPosition),
    onPanUpdate: (d) => _report(d.localPosition),
    child: CustomPaint(
      size: const Size(_size, _size),
      painter: _SpinPainter(spin),
    ),
  );

  void _report(Offset local) {
    const radius = _size / 2;
    onSpin(
      Offset(
        (local.dx - radius) / radius,
        // Screen y grows downward; follow is up.
        -(local.dy - radius) / radius,
      ),
    );
  }
}

class _SpinPainter extends CustomPainter {
  const _SpinPainter(this.spin);

  final Offset spin;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    canvas
      ..drawCircle(
        centre,
        r,
        Paint()
          ..shader = ui.Gradient.radial(
            centre.translate(-r * 0.35, -r * 0.35),
            r * 1.4,
            <Color>[Colors.white, const Color(0xFFCFC9B8)],
          ),
      )
      ..drawCircle(
        centre,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = const Color(0x33000000),
      )
      // The miscue limit, drawn so the player can see where the tip stops
      // gripping.
      ..drawCircle(
        centre,
        r * Aim.miscueLimit,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = const Color(0x22000000),
      )
      ..drawCircle(
        centre + Offset(spin.dx * r, -spin.dy * r),
        6,
        Paint()..color = cueTip,
      );
  }

  @override
  bool shouldRepaint(_SpinPainter old) => old.spin != spin;
}

/// Naming a pocket for the eight.
class _PocketCaller extends StatelessWidget {
  const _PocketCaller({required this.called, required this.onCall});

  final int? called;
  final void Function(int? pocket) onCall;

  /// Pocket numbering follows the protocol: 0 and 2 are the left corners
  /// bottom then top, 1 and 3 the right corners, 4 and 5 the sides.
  static const _pockets = <(int, String)>[
    (2, "top left"),
    (3, "top right"),
    (4, "left side"),
    (5, "right side"),
    (0, "bottom left"),
    (1, "bottom right"),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text("CALL THE 8", style: Theme.of(context).textTheme.labelSmall),
      const SizedBox(height: 6),
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children: <Widget>[
          for (final (int id, String label) in _pockets)
            ChoiceChip(
              label: Text(label, style: const TextStyle(fontSize: 12)),
              selected: called == id,
              onSelected: (picked) => onCall(picked ? id : null),
              backgroundColor: const Color(0xFF0E2417),
              selectedColor: const Color(0xFF1E8449),
              side: BorderSide.none,
            ),
        ],
      ),
    ],
  );
}
