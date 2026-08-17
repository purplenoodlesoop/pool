import "dart:ui" show Offset, Rect;

import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;

part "table_geometry.freezed.dart";

/// Table geometry, in metres, mirroring the server's `Pool.Table`.
///
/// These are normative in SPEC.md section 6 and the two sides must agree: the
/// server decides where balls end up and the client draws them there. Nothing
/// here is used for physics — the client performs none — only for laying the
/// felt out and turning world coordinates into pixels.
final class TableGeometry {
  const TableGeometry._();

  /// The long axis runs along +y, so the table is portrait-native and the
  /// client never rotates anything.
  static const width = 1.270;
  static const length = 2.540;

  static const ballRadius = 0.028575;
  static const double ballDiameter = ballRadius * 2;

  /// Cue-ball placement before the break is restricted to below this line.
  static const headString = 0.635;

  static const double cornerPocketRadius = 0.114 / 2;
  static const double sidePocketRadius = 0.127 / 2;

  /// Pocket centres, numbered as the protocol documents: 0 and 2 are the left
  /// corners bottom then top, 1 and 3 the right corners, 4 and 5 the sides.
  static const pocketCentres = <Offset>[
    Offset.zero,
    Offset(width, 0),
    Offset(0, length),
    Offset(width, length),
    Offset(0, length / 2),
    Offset(width, length / 2),
  ];

  static double pocketRadius(int pocket) =>
      pocket >= 4 ? sidePocketRadius : cornerPocketRadius;

  static const bounds = Rect.fromLTWH(0, 0, width, length);
}

/// Maps table metres to screen pixels and back.
///
/// The table always fits the available box with its aspect ratio intact, so
/// the same projection serves rendering and hit-testing; aiming would drift
/// from the felt if the two computed it differently.
@freezed
abstract class TableProjection with _$TableProjection {
  const TableProjection._();

  const factory TableProjection({
    /// Screen position of the table's (0, 0) corner.
    required Offset origin,

    /// Pixels per metre.
    required double scale,
  }) = _TableProjection;

  /// Fit the table into [box], leaving room for the rails.
  factory TableProjection.fit(Rect box, {required double railMetres}) {
    final totalWidth = TableGeometry.width + railMetres * 2;
    final totalLength = TableGeometry.length + railMetres * 2;
    final scale = (box.width / totalWidth) < (box.height / totalLength)
        ? box.width / totalWidth
        : box.height / totalLength;
    final drawnWidth = totalWidth * scale;
    final drawnLength = totalLength * scale;
    final corner = Offset(
      box.left + (box.width - drawnWidth) / 2 + railMetres * scale,
      box.top + (box.height - drawnLength) / 2 + railMetres * scale,
    );
    return TableProjection(origin: corner, scale: scale);
  }

  /// Table coordinates to screen. The y axis is flipped so that the foot of
  /// the table — where the rack sits — is drawn at the top, which is how a
  /// player standing at the head sees it.
  Offset toScreen(double x, double y) => Offset(
    origin.dx + x * scale,
    origin.dy + (TableGeometry.length - y) * scale,
  );

  Offset toWorld(Offset screen) => Offset(
    (screen.dx - origin.dx) / scale,
    TableGeometry.length - (screen.dy - origin.dy) / scale,
  );

  double metres(double m) => m * scale;
}

/// Where the cue ball is, or is about to be.
///
/// After a scratch the ball is out of play, and the server spots it for a
/// player who simply shoots instead of placing it first — behind the head
/// string before the break, otherwise centred a quarter up the table. This
/// mirrors that rule exactly. The two must agree: the client draws the ball
/// and aims from it, and the server decides where it actually was, so a
/// disagreement is an aiming line that lies.
Offset cueBallOf(pb.MatchView match, Offset? placing) {
  if (placing != null) {
    return placing;
  }
  for (final ball in match.table.balls) {
    if (ball.ball == 0 && !ball.pocketed) {
      return Offset(ball.pos.x, ball.pos.y);
    }
  }
  return match.behindHeadString
      ? const Offset(TableGeometry.width / 2, TableGeometry.headString / 2)
      : const Offset(TableGeometry.width / 2, TableGeometry.length / 4);
}
