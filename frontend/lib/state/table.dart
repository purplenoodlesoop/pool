import "dart:math" as math;
import "dart:ui" show Offset;

import "package:caffeine/caffeine.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/audio/synth.dart";
import "package:pool_app/game/aim.dart";
import "package:pool_app/game/pool_game.dart";
import "package:pool_app/game/table_geometry.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/play.pb.dart" as play;
import "package:pool_app/state/app.dart";
import "package:pool_app/state/live.dart";

part "table.freezed.dart";

/// One open table.
///
/// Everything here is bound to the scope the table screen forks, so it is
/// created when the table is opened and destroyed with it — including the
/// render loop and the audio context. The screen itself holds nothing.

/// Which match the table is showing.
///
/// Never cleared: leaving the table pops the page over several frames, and a
/// screen that forgot which match it was on halfway through would spend them
/// showing a spinner.
final Store<String> openMatchId = Store.accum((ctx) {
  ctx.on(destination, (where) async* {
    if (where is AtTable) {
      yield where.matchId;
    }
  });
  final where = destination(ctx);
  return where is AtTable ? where.matchId : "";
}, debugLabel: "openMatchId");

/// The match as the server last described it.
final Store<pb.MatchView?> openedMatch = Store.derive(
  (source) => live(source)[openMatchId(source)],
  debugLabel: "openedMatch",
);

// ── Resources ───────────────────────────────────────────────────────────────

/// Sound. Audio cannot start outside a gesture, so the context is built on the
/// first touch and held from then on.
final Store<Synth?> synth = Store.accum((ctx) {
  ctx
    ..on(wokeUp, (_) async* {
      if (ctx.current == null) {
        yield Synth.start();
      }
    })
    ..on(shotEventsCrossed, (events) async* {
      final it = ctx.current;
      if (it != null) {
        events.forEach(it.play);
      }
    })
    ..on(cueStruck, (power) async* {
      ctx.current?.cueStrike(power);
    });
  return null;
}, debugLabel: "synth");

/// The felt, and the loop that draws it.
final Store<PoolGame> game = Store.accum((ctx) {
  // The table's sound is part of its apparatus, and reading it here is what
  // brings it into being before the first touch — the only moment at which a
  // browser will let it start.
  synth(ctx);
  return PoolGame(
    onShotEvents: (events) => shotEventsCrossed(ctx, events),
    onShotFinished: () => shotSettled(ctx),
  );
}, debugLabel: "game");

// ── Events ──────────────────────────────────────────────────────────────────

/// The first touch anywhere on the table, which is what permits audio.
const wokeUp = Event<void>(debugLabel: "wokeUp");

/// Pointer positions, in the screen space of the game widget. The table reads
/// them, not the screen: turning a touch into an aim needs the projection and
/// the position of the cue ball, and both live here.
const dragBegan = Event<Offset>(debugLabel: "dragBegan");
const dragged = Event<Offset>(debugLabel: "dragged");

const poweredTo = Event<double>(debugLabel: "poweredTo");
const spunTo = Event<Offset>(debugLabel: "spunTo");
const pocketCalled = Event<int?>(debugLabel: "pocketCalled");

const shootRequested = Event<void>(debugLabel: "shootRequested");

/// The server has answered; whatever the answer, this shot is over.
const shotSent = Event<void>(debugLabel: "shotSent");

/// The balls have stopped.
const shotSettled = Event<void>(debugLabel: "shotSettled");

/// Contacts crossed in a frame of playback, for the synthesiser.
const shotEventsCrossed = Event<List<pb.Event>>(
  debugLabel: "shotEventsCrossed",
);

const cueStruck = Event<double>(debugLabel: "cueStruck");

/// Something worth saying to the player, shown for a few seconds.
const noticed = Event<String>(debugLabel: "noticed");

final Store<String?> notice = Store.accum((ctx) {
  ctx.on(
    noticed,
    (message) async* {
      yield message;
      await Future<void>.delayed(const Duration(seconds: 4));
      yield null;
    },
    // A new thing to say replaces the old one and restarts its welcome.
    concurrency: Concurrency.restart,
  );
  return null;
}, debugLabel: "notice");

// ── Lining up ───────────────────────────────────────────────────────────────

/// How the player is addressing the ball.
@freezed
abstract class Cue with _$Cue {
  const Cue._();

  const factory Cue({
    required Aim aim,

    /// Whether this shot has been lined up, which is what puts the cue and
    /// the aiming line on the felt.
    required bool aiming,

    /// Where the cue ball is being put, while the player has it in hand.
    required Offset? placing,

    /// Whether this gesture moves the ball rather than aiming.
    ///
    /// Having ball in hand must not cost you the ability to aim, which is
    /// what happens if every drag repositions the ball. Grabbing the cue ball
    /// moves it; dragging anywhere else lines the shot up — the same split a
    /// player makes with their hand on a real table.
    required bool moving,

    /// The pocket named for the eight, which is the only called shot.
    required int? called,
  }) = _Cue;

  static const down = Cue(
    aim: Aim(),
    aiming: false,
    placing: null,
    moving: false,
    called: null,
  );

  Cue aimedAt(double angle) =>
      copyWith(aim: aim.withAngle(angle), aiming: true);

  Cue poweredTo(double power) => copyWith(aim: aim.withPower(power));

  Cue spunTo(Offset spin) => copyWith(aim: aim.withSpin(spin));

  Cue taking({required bool ball}) => copyWith(moving: ball);

  Cue placedAt(Offset? where) => copyWith(placing: where);

  Cue calling(int? pocket) => copyWith(called: pocket);

  /// Struck: the ball is gone from the hand and the line comes off the felt,
  /// but the power and spin stay where the player left them.
  Cue get struck => copyWith(aiming: false, placing: null, moving: false);
}

/// Aim telemetry, at about ten a second. Lossy on purpose: the opponent wants
/// to see the cue move, not to receive every frame of it.
const _presenceEvery = Duration(milliseconds: 100);

final Store<Cue> cue = Store.accum((ctx) {
  Stream<Cue> publish(Offset _) async* {
    final me = session(ctx);
    final match = openedMatch(ctx);
    if (me == null || match == null || !playable(ctx)) {
      return;
    }
    final it = ctx.current;
    final held = it.placing;
    await api(ctx)
        .sendPresence(
          me.token,
          matchId: match.matchId,
          angle: it.aim.angle,
          power: it.aim.power,
          spin: pb.Vec2(x: it.aim.spin.dx, y: it.aim.spin.dy),
          cueBall: held == null ? null : pb.Vec2(x: held.dx, y: held.dy),
        )
        .catchError((Object _) => play.SendPresenceResponse());
    await Future<void>.delayed(_presenceEvery);
  }

  ctx
    ..on(dragBegan, (local) async* {
      final match = shownMatch(ctx);
      if (match == null || !playable(ctx)) {
        return;
      }
      final world = game(ctx).projection.toWorld(local);
      final ball =
          canPlace(ctx) &&
          (world - cueBallOf(match, ctx.current.placing)).distance <
              TableGeometry.ballDiameter * 1.8;
      yield _dragged(ctx.current.taking(ball: ball), world, match);
    })
    ..on(dragged, (local) async* {
      final match = shownMatch(ctx);
      if (match == null || !playable(ctx)) {
        return;
      }
      yield _dragged(ctx.current, game(ctx).projection.toWorld(local), match);
    })
    ..on(dragBegan, publish, concurrency: Concurrency.drop)
    ..on(dragged, publish, concurrency: Concurrency.drop)
    ..on(poweredTo, (power) async* {
      yield ctx.current.poweredTo(power);
    })
    ..on(spunTo, (spin) async* {
      yield ctx.current.spunTo(spin);
    })
    ..on(pocketCalled, (pocket) async* {
      yield ctx.current.calling(pocket);
    })
    ..on(shotSent, (_) async* {
      yield ctx.current.struck;
    });
  return Cue.down;
}, debugLabel: "cue");

/// Where the drag puts things: the ball if it was grabbed, the aim otherwise.
Cue _dragged(Cue current, Offset world, pb.MatchView match) {
  if (current.moving) {
    return current.placedAt(_onTable(world, match));
  }
  final delta = world - cueBallOf(match, current.placing);
  return delta.distance < TableGeometry.ballRadius
      ? current
      : current.aimedAt(math.atan2(delta.dy, delta.dx));
}

Offset _onTable(Offset world, pb.MatchView match) => Offset(
  world.dx.clamp(
    TableGeometry.ballRadius,
    TableGeometry.width - TableGeometry.ballRadius,
  ),
  match.behindHeadString
      ? world.dy.clamp(TableGeometry.ballRadius, TableGeometry.headString)
      : world.dy.clamp(
          TableGeometry.ballRadius,
          TableGeometry.length - TableGeometry.ballRadius,
        ),
);

/// Where the cue ball is: in the player's hand if they are holding it, on the
/// table otherwise.
Offset cueBallOf(pb.MatchView match, Offset? placing) {
  if (placing != null) {
    return placing;
  }
  for (final ball in match.table.balls) {
    if (ball.ball == 0 && !ball.pocketed) {
      return Offset(ball.pos.x, ball.pos.y);
    }
  }
  return const Offset(TableGeometry.width / 2, TableGeometry.headString / 2);
}

// ── Taking a shot, and watching one ─────────────────────────────────────────

@freezed
abstract class Shot with _$Shot {
  const Shot._();

  const factory Shot({
    /// A shot is with the server.
    required bool sending,

    /// The table as it stood when the shot now rolling was struck.
    ///
    /// A shot arrives with the state it produced, and that state is taken at
    /// once — the lobby needs it whether or not a table is open. Holding the
    /// previous one here is what stops the screen announcing the result over
    /// the top of the animation: an opponent would otherwise read "your shot"
    /// while the pack was still spreading.
    required pb.MatchView? frozen,
  }) = _Shot;

  static const none = Shot(sending: false, frozen: null);

  Shot get away => copyWith(sending: true);

  Shot get arrived => copyWith(sending: false);

  Shot holding(pb.MatchView? view) => copyWith(frozen: view);
}

final Store<Shot> shot = Store.accum((ctx) {
  ctx
    ..on(
      shootRequested,
      (_) async* {
        final me = session(ctx);
        final match = openedMatch(ctx);
        if (me == null || match == null) {
          return;
        }
        final lined = cue(ctx);
        final client = api(ctx);
        yield ctx.current.away;
        cueStruck(ctx, lined.aim.power);
        try {
          final held = lined.placing;
          if (held != null) {
            await client.placeCueBall(
              me.token,
              matchId: match.matchId,
              position: pb.Vec2(x: held.dx, y: held.dy),
              idempotencyKey: idempotencyKey(),
            );
          }
          final outcome = await client.takeShot(
            me.token,
            matchId: match.matchId,
            shot: pb.Shot(
              angle: lined.aim.angle,
              power: lined.aim.power,
              spin: pb.Vec2(x: lined.aim.spin.dx, y: lined.aim.spin.dy),
              calledPocket: lined.called,
            ),
            idempotencyKey: idempotencyKey(),
          );
          // A break that fails to drive four balls to a cushion is re-racked.
          // The table simply resets, which is indistinguishable from a glitch
          // unless somebody says so.
          if (match.phase == pb.MatchPhase.MATCH_PHASE_BREAK &&
              outcome.after.phase == pb.MatchPhase.MATCH_PHASE_BREAK) {
            noticed(ctx, "illegal break — four balls must reach a cushion");
          }
        } on Object catch (error) {
          noticed(ctx, humanise(error));
        }
        shotSent(ctx);
        yield ctx.current.arrived;
      },
      // The shot is already gone; a second tap must not send another.
      concurrency: Concurrency.drop,
    )
    ..on(shotArrived, (arrived) async* {
      if (arrived.shot.matchId != openMatchId(ctx)) {
        return;
      }
      final felt = game(ctx)..playShot(arrived.shot.result);
      // Freeze only if there is something to watch, so a shot with nothing in
      // it cannot leave the screen holding a state that never lifts.
      if (felt.isAnimating) {
        yield ctx.current.holding(arrived.before);
      }
    })
    ..on(shotSettled, (_) async* {
      yield ctx.current.holding(null);
    })
    ..on(presenceObserved, (seen) async* {
      if (seen.matchId == openMatchId(ctx)) {
        game(ctx).presence = seen;
      }
    });
  return Shot.none;
}, debugLabel: "shot");

// ── What the screen renders ─────────────────────────────────────────────────

/// The match the table is showing: the state a shot produced only once its
/// balls have stopped.
final Store<pb.MatchView?> shownMatch = Store.derive(
  (source) => shot(source).frozen ?? openedMatch(source),
  debugLabel: "shownMatch",
);

/// A shot is playing out.
final Store<bool> rolling = Store.derive(
  (source) => shot(source).frozen != null,
  debugLabel: "rolling",
);

final Store<bool> yourShot = Store.derive(
  (source) => shownMatch(source)?.turn == myWords(source),
  debugLabel: "yourShot",
);

final Store<bool> finished = Store.derive(
  (source) => shownMatch(source)?.phase == pb.MatchPhase.MATCH_PHASE_FINISHED,
  debugLabel: "finished",
);

/// Whether the table takes input at all.
final Store<bool> playable = Store.derive(
  (source) =>
      shownMatch(source) != null &&
      yourShot(source) &&
      !finished(source) &&
      !rolling(source),
  debugLabel: "playable",
);

final Store<bool> canPlace = Store.derive(
  (source) => playable(source) && (shownMatch(source)?.ballInHand ?? false),
  debugLabel: "canPlace",
);

/// The eight is the only called shot, and only once a player's group is
/// cleared. Asking the server would be authoritative but slower than the
/// player's thumb; getting it wrong here costs nothing, because the server
/// refuses the shot either way.
final Store<bool> eightIsTarget = Store.derive((source) {
  final match = shownMatch(source);
  if (match == null || match.myGroup == pb.BallGroup.BALL_GROUP_UNSPECIFIED) {
    return false;
  }
  final solids = match.myGroup == pb.BallGroup.BALL_GROUP_SOLIDS;
  for (final ball in match.table.balls) {
    final mine = solids
        ? ball.ball >= 1 && ball.ball <= 7
        : ball.ball >= 9 && ball.ball <= 15;
    if (mine && !ball.pocketed) {
      return false;
    }
  }
  return true;
}, debugLabel: "eightIsTarget");
