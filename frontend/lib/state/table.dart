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
///
/// Raw pointers, not a gesture recogniser. A recogniser arbitrates: it holds a
/// touch back while it decides whether it is a tap or a drag, it reports the
/// point at which it made up its mind rather than the point the finger went
/// down on, and it abandons the gesture outright when something else wins the
/// arena — a browser's own long-press among them, which is why holding still
/// on a phone used to buzz and then leave the cue somewhere nobody put it. On
/// a felt that is aimed by dragging, every one of those is a way for the aim
/// to end up somewhere the player did not choose.
const dragBegan = Event<Touch>(debugLabel: "dragBegan");
const dragged = Event<Touch>(debugLabel: "dragged");

/// The finger left the felt — or the gesture was taken away, which as far as
/// the cue is concerned is the same thing.
const dragEnded = Event<int>(debugLabel: "dragEnded");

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

// ── Lining up ───────────────────────────────────────────────────────────────

/// A pointer, and where it is on the game widget.
///
/// The identity travels with the position because a felt is a big target and
/// hands have more than one finger. Only the pointer that started a gesture is
/// allowed to continue it; a second one landing mid-drag is ignored rather
/// than allowed to fight the first for the cue.
@freezed
abstract class Touch with _$Touch {
  const factory Touch({required int pointer, required Offset at}) = _Touch;
}

/// What a finger on the felt is doing.
@freezed
sealed class Grip with _$Grip {
  /// Nothing has hold of the table.
  const factory Grip.none() = NoGrip;

  /// The cue ball is being carried, which only ball in hand allows.
  const factory Grip.ball({required int pointer}) = CarryingBall;

  /// The cue is being swung about the ball; [last] is where the pointer was
  /// read last.
  const factory Grip.swing({required int pointer, required Offset last}) =
      Swinging;
}

/// The aim each table was left lined up at.
///
/// Deliberately not one of the stores the table screen forks: this one has to
/// outlive the scope that is created when a match is opened and destroyed when
/// it is left. Without it, stepping back to the lobby returns the cue to its
/// default of straight up the table — and on a phone that step is not always
/// deliberate, since a sideways drag near the edge of the screen is also how
/// Android is told to go back. The shot that follows goes straight up, and
/// nothing on screen ever said the aim had gone.
const aimTaken = Event<({String matchId, Aim aim})>(debugLabel: "aimTaken");

final Store<Map<String, Aim>> rememberedAims = Store.accum((ctx) {
  ctx.on(aimTaken, (it) async* {
    yield Map<String, Aim>.unmodifiable(<String, Aim>{
      ...ctx.current,
      it.matchId: it.aim,
    });
  });
  return const <String, Aim>{};
}, debugLabel: "rememberedAims");

/// How the player is addressing the ball.
@freezed
abstract class Cue with _$Cue {
  const Cue._();

  const factory Cue({
    required Aim aim,

    /// Where the cue ball is being put, while the player has it in hand.
    required Offset? placing,

    /// What the player's finger is doing, if anything.
    ///
    /// Having ball in hand must not cost you the ability to aim, which is
    /// what happens if every drag repositions the ball. Grabbing the cue ball
    /// moves it; dragging anywhere else lines the shot up — the same split a
    /// player makes with their hand on a real table.
    required Grip grip,

    /// The pocket named for the eight, which is the only called shot.
    required int? called,
  }) = _Cue;

  static const down = Cue(
    aim: Aim(),
    placing: null,
    grip: Grip.none(),
    called: null,
  );

  Cue aimedAt(double angle) => copyWith(aim: aim.withAngle(angle));

  /// Swing the cue by [radians], wrapped back into a single turn. The angle
  /// accumulates over a drag rather than being read off the finger, so
  /// without this a long session would walk it out to where a float stops
  /// resolving small movements.
  Cue turnedBy(double radians) =>
      copyWith(aim: aim.withAngle(wrappedAngle(aim.angle + radians)));

  Cue poweredTo(double power) => copyWith(aim: aim.withPower(power));

  Cue spunTo(Offset spin) => copyWith(aim: aim.withSpin(spin));

  Cue holding(Grip held) => copyWith(grip: held);

  Cue get released => copyWith(grip: const Grip.none());

  Cue placedAt(Offset? where) => copyWith(placing: where);

  Cue calling(int? pocket) => copyWith(called: pocket);

  /// Struck: the ball is gone from the hand and the line comes off the felt,
  /// but the power and spin stay where the player left them.
  Cue get struck => copyWith(placing: null, grip: const Grip.none());
}

/// Aim telemetry, at about ten a second. Lossy on purpose: the opponent wants
/// to see the cue move, not to receive every frame of it.
const _presenceEvery = Duration(milliseconds: 100);

/// How long after a shot's own duration the table gives up waiting for the
/// animation to report itself finished.
const _settleGrace = Duration(seconds: 2);

final Store<Cue> cue = Store.accum((ctx) {
  Stream<Cue> publish(Object _) async* {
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

  /// Where the drag is happening, in table space — or null if the table
  /// cannot be touched, or has not been laid out yet.
  ({Offset world, Offset pivot})? place(Touch touch) {
    final match = shownMatch(ctx);
    if (match == null || !playable(ctx)) {
      return null;
    }
    final world = game(ctx).projection.toWorld(touch.at);
    // Before the first layout the projection has no scale and every point
    // maps to infinity. An aim taken from one of those is not wrong by a
    // little, it is not a number at all.
    if (!world.isFinite) {
      return null;
    }
    return (world: world, pivot: cueBallOf(match, ctx.current.placing));
  }

  ctx
    ..on(dragBegan, (touch) async* {
      // The newest touch takes the cue, whatever was holding it before.
      //
      // It used to be the opposite — first come, first served until they let
      // go — which assumed every gesture ends in an event that says so. A
      // browser does not promise that. A second finger, a palm along the edge
      // of a phone, a pointer the page takes back without a cancel: any of
      // them leaves a grip that is never released, and from then on every
      // touch is turned away at this line while the power slider, which does
      // not come through here, goes on working perfectly. That is an aim which
      // is dead for the rest of the game with nothing on screen to say so.
      final spot = place(touch);
      if (spot == null) {
        return;
      }
      final grabbing =
          canPlace(ctx) &&
          (spot.world - spot.pivot).distance <
              TableGeometry.ballDiameter * 1.8;
      if (grabbing) {
        yield ctx.current
            .holding(Grip.ball(pointer: touch.pointer))
            .placedAt(_onTable(spot.world, shownMatch(ctx)!));
        return;
      }
      yield ctx.current.holding(
        Grip.swing(pointer: touch.pointer, last: spot.world),
      );
    })
    ..on(dragged, (touch) async* {
      final grip = ctx.current.grip;
      if (grip is NoGrip || _pointerOf(grip) != touch.pointer) {
        return;
      }
      final spot = place(touch);
      if (spot == null) {
        return;
      }
      final next = switch (grip) {
        CarryingBall() => ctx.current.placedAt(
          _onTable(spot.world, shownMatch(ctx)!),
        ),
        final Swinging swing => _swung(ctx.current, swing, spot),
        NoGrip() => ctx.current,
      };
      yield next;
      _remember(ctx, next);
    })
    ..on(dragEnded, (pointer) async* {
      final grip = ctx.current.grip;
      if (grip is NoGrip || _pointerOf(grip) != pointer) {
        return;
      }
      final next = ctx.current.released;
      yield next;
      _remember(ctx, next);
    })
    ..on(dragBegan, publish, concurrency: Concurrency.drop)
    ..on(dragged, publish, concurrency: Concurrency.drop)
    ..on(poweredTo, (power) async* {
      final next = ctx.current.poweredTo(power);
      yield next;
      _remember(ctx, next);
    })
    ..on(spunTo, (spin) async* {
      final next = ctx.current.spunTo(spin);
      yield next;
      _remember(ctx, next);
    })
    ..on(pocketCalled, (pocket) async* {
      yield ctx.current.calling(pocket);
    })
    ..on(shotSent, (_) async* {
      yield ctx.current.struck;
    });
  return Cue.down.copyWith(
    aim: rememberedAims(ctx)[openMatchId(ctx)] ?? const Aim(),
  );
}, debugLabel: "cue");

/// Put the aim somewhere it will still be if this table is closed and opened
/// again, which on a phone can happen without the player meaning it.
void _remember(StoreAcc<Cue> ctx, Cue it) =>
    aimTaken(ctx, (matchId: openMatchId(ctx), aim: it.aim));

int _pointerOf(Grip grip) => switch (grip) {
  NoGrip() => -1,
  CarryingBall(:final pointer) => pointer,
  Swinging(:final pointer) => pointer,
};

/// Turn the cue by however far the finger travelled around the ball.
Cue _swung(Cue current, Swinging swing, ({Offset world, Offset pivot}) spot) =>
    current
        .turnedBy(sweptBy(pivot: spot.pivot, from: swing.last, to: spot.world))
        .holding(swing.copyWith(last: spot.world));

// The finger leaving the felt — lifted, or taken away by the browser, which
// as far as the cue is concerned is the same thing — does nothing but let go.
// The aim is wherever the drag swept it.
//
// A guard used to hand back the angle from a tenth of a second before the
// release, on the grounds that a fingertip rolls as it leaves the glass. It
// cannot tell that roll from a slow, deliberate two-degree correction: they
// are the same movement, and only the player knows which one it was. So every
// fine adjustment was quietly undone at the instant of making it, and only a
// fast sweep ever survived — which is an aim that ignores exactly the
// corrections aiming consists of.

Offset _onTable(Offset world, pb.MatchView match) => Offset(
  world.dx.clamp(
    TableGeometry.ballRadius,
    TableGeometry.width - TableGeometry.ballRadius,
  ),
  match.behindHeadString
      ? world.dy.clamp(
          TableGeometry.ballRadius,
          // The server asks for strictly behind the line, so stopping the
          // drag exactly on it would place a ball it then refuses to let you
          // shoot. A millimetre short is invisible and always accepted.
          TableGeometry.headString - 0.001,
        )
      : world.dy.clamp(
          TableGeometry.ballRadius,
          TableGeometry.length - TableGeometry.ballRadius,
        ),
);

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
        // One key per request, both settled before the first attempt. That is
        // what makes a shot safe to send again: the server recognises the
        // repeat and hands back what it already did rather than shooting
        // twice. A key generated per attempt would turn every retry into a
        // second shot, which is the thing this exists to prevent.
        final stamp = idempotencyKey();
        try {
          final held = lined.placing;
          if (held != null) {
            await insisting(
              () => client.placeCueBall(
                me.token,
                matchId: match.matchId,
                position: pb.Vec2(x: held.dx, y: held.dy),
                idempotencyKey: "$stamp-place",
              ),
            );
          }
          final outcome = await insisting(
            () => client.takeShot(
              me.token,
              matchId: match.matchId,
              shot: pb.Shot(
                angle: lined.aim.angle,
                power: lined.aim.power,
                spin: pb.Vec2(x: lined.aim.spin.dx, y: lined.aim.spin.dy),
                calledPocket: lined.called,
              ),
              idempotencyKey: "$stamp-shot",
            ),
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
    // The felt says when a shot is done, and it is right whenever it is being
    // painted. This says so regardless — because a shot that never ends holds
    // the table on the state before it, and a table held there is one that
    // reports itself as rolling, refuses every drag, and sends the next shot
    // out at whatever angle the cue was last left at. One stuck animation
    // should cost a few seconds of watching, not the match.
    ..on(
      shotArrived,
      (arrived) async* {
        if (arrived.shot.matchId != openMatchId(ctx)) {
          return;
        }
        await Future<void>.delayed(
          Duration(
            milliseconds:
                (arrived.shot.result.duration * 1000).round() +
                _settleGrace.inMilliseconds,
          ),
        );
        shotSettled(ctx);
      },
      concurrency: Concurrency.restart,
    )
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
/// Everything that belongs to one open table.
///
/// The screen forks a scope over exactly this set, and it must be exactly this
/// set: every store here either holds the table's own state or is derived from
/// one that does. Leaving one out does not leave it missing — it leaves a
/// second copy of it at the root, quietly, built from root copies of
/// everything underneath it.
///
/// That is not a theoretical tidiness point. `shownMatch` and [rolling] read
/// [shot]; left unforked, they instantiated a second [shot] at the root, and
/// events broadcast to every scope, so a tap on "shoot" was handled twice.
/// One handler read the table's cue and sent the angle the player had aimed.
/// The other read a root cue whose drags had all been discarded — its
/// projection came from a game that was never attached to a widget, so every
/// touch mapped to infinity — and sent the default: straight up the table.
/// Two shots raced, and whichever arrived first was the one that counted.
final tableStores = <StoreOverride>{
  game,
  synth,
  cue,
  shot,
  shownMatch,
  rolling,
  yourShot,
  finished,
  playable,
  canPlace,
  eightIsTarget,
};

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
