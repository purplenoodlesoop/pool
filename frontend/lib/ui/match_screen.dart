import "dart:async";
import "dart:math" as math;

import "package:flame/game.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/audio/synth.dart";
import "package:pool_app/game/aim.dart";
import "package:pool_app/game/pool_game.dart";
import "package:pool_app/game/table_geometry.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/play.pb.dart" as play;
import "package:pool_app/net/api.dart";
import "package:pool_app/state/session.dart";
import "package:pool_app/state/stores.dart";
import "package:pool_app/theme.dart";
import "package:pool_app/ui/controls.dart";

/// One match: the table, and the three things you can do to it.
///
/// Shots are never animated from the response to taking one. Both players see
/// a shot because it arrives on the subscription, so there is exactly one code
/// path from a shot to the felt and no chance of the shooter and the opponent
/// seeing different things.
class MatchScreen extends StatefulWidget {
  const MatchScreen({
    required this.api,
    required this.session,
    required this.matchId,
    super.key,
  });

  final PoolApi api;
  final Session session;
  final String matchId;

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  /// The game owns a render loop, so it is a resource rather than a value.
  late final _game = PoolGame(
    onShotEvents: _onShotEvents,
    onShotFinished: _onShotFinished,
  );

  StreamSubscription<play.ShotPlayed>? _shots;
  StreamSubscription<play.Presence>? _presence;
  Timer? _presenceThrottle;
  var _wired = false;

  /// The table as it stood when the shot now playing was struck. Null when
  /// nothing is rolling, and then the live state is shown as it arrives.
  pb.MatchView? _frozen;

  /// What the last build put on screen, which is what gets frozen when a shot
  /// arrives.
  pb.MatchView? _shown;

  /// Audio cannot start outside a gesture, so the context is built on the
  /// first touch and held from then on.
  Synth? _synth;

  var _aim = const Aim.initial();
  var _aiming = false;
  var _sending = false;
  Offset? _placing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_wired) {
      return;
    }
    _wired = true;
    final scope = Caffeine.of(context);
    _shots = scope.listen(shotPlayed, (event) {
      if (event.matchId != widget.matchId) {
        return;
      }
      _game.playShot(event.result);
      // The event also carries the state the shot produced, and the store has
      // already taken it — the lobby needs it whether or not this screen is
      // watching. So hold what was on the table when the shot was struck until
      // the balls have stopped, or the screen announces the result over the
      // top of the animation: the opponent would read "your shot" while the
      // pack is still spreading. Freeze only when there is something to watch,
      // so a shot with nothing in it cannot leave the screen holding a state
      // that never lifts.
      if (_game.isAnimating) {
        setState(() => _frozen ??= _shown);
      }
    });
    _presence = scope.listen(presenceObserved, (event) {
      if (event.matchId != widget.matchId) {
        return;
      }
      _game.presence = event;
    });
  }

  @override
  void dispose() {
    _presenceThrottle?.cancel();
    unawaited(_shots?.cancel());
    unawaited(_presence?.cancel());
    super.dispose();
  }

  void _onShotEvents(List<pb.Event> events) {
    final synth = _synth;
    if (synth == null) {
      return;
    }
    events.forEach(synth.play);
  }

  /// The balls have stopped, so the outcome can be shown.
  void _onShotFinished() {
    if (mounted) {
      setState(() => _frozen = null);
    }
  }

  void _wake() => _synth ??= Synth.start();

  pb.MatchView? _match(BuildContext context) {
    for (final candidate in context.state(matches)) {
      if (candidate.matchId == widget.matchId) {
        return candidate;
      }
    }
    return null;
  }

  // ── Input ────────────────────────────────────────────────────────────────

  void _aimAt(Offset local, pb.MatchView match) {
    final cue = _cueBall(match);
    final world = _game.projection.toWorld(local);
    final delta = world - cue;
    if (delta.distance < TableGeometry.ballRadius) {
      return;
    }
    setState(() {
      _aim = _aim.withAngle(math.atan2(delta.dy, delta.dx));
      _aiming = true;
    });
    _publishPresence(match);
  }

  void _place(Offset local, pb.MatchView match) {
    final world = _game.projection.toWorld(local);
    final x = world.dx.clamp(
      TableGeometry.ballRadius,
      TableGeometry.width - TableGeometry.ballRadius,
    );
    final y = match.behindHeadString
        ? world.dy.clamp(TableGeometry.ballRadius, TableGeometry.headString)
        : world.dy.clamp(
            TableGeometry.ballRadius,
            TableGeometry.length - TableGeometry.ballRadius,
          );
    setState(() => _placing = Offset(x, y));
    _game.placing = _placing;
  }

  /// Aim telemetry, at about ten a second. Lossy on purpose: the opponent
  /// wants to see the cue move, not to receive every frame of it.
  void _publishPresence(pb.MatchView match) {
    if (_presenceThrottle?.isActive ?? false) {
      return;
    }
    _presenceThrottle = Timer(const Duration(milliseconds: 100), () {});
    unawaited(
      widget.api
          .sendPresence(
            widget.session.token,
            matchId: match.matchId,
            angle: _aim.angle,
            power: _aim.power,
            spin: pb.Vec2(x: _aim.spin.dx, y: _aim.spin.dy),
            cueBall: _placing == null
                ? null
                : pb.Vec2(x: _placing!.dx, y: _placing!.dy),
          )
          .catchError((Object _) => play.SendPresenceResponse()),
    );
  }

  Future<void> _shoot(pb.MatchView match) async {
    if (_sending) {
      return;
    }
    setState(() => _sending = true);
    _synth?.cueStrike(_aim.power);
    try {
      final placing = _placing;
      if (placing != null) {
        await widget.api.placeCueBall(
          widget.session.token,
          matchId: match.matchId,
          position: pb.Vec2(x: placing.dx, y: placing.dy),
          idempotencyKey: "place-${DateTime.now().microsecondsSinceEpoch}",
        );
        if (mounted) {
          setState(() => _placing = null);
          _game.placing = null;
        }
      }
      final outcome = await widget.api.takeShot(
        widget.session.token,
        matchId: match.matchId,
        shot: pb.Shot(
          angle: _aim.angle,
          power: _aim.power,
          spin: pb.Vec2(x: _aim.spin.dx, y: _aim.spin.dy),
          calledPocket: _called,
        ),
        idempotencyKey: "shot-${DateTime.now().microsecondsSinceEpoch}",
      );
      // A break that fails to drive four balls to a cushion is re-racked. The
      // table simply resets, which is indistinguishable from a glitch unless
      // somebody says so.
      final reracked =
          match.phase == pb.MatchPhase.MATCH_PHASE_BREAK &&
          outcome.after.phase == pb.MatchPhase.MATCH_PHASE_BREAK;
      if (reracked && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("illegal break — four balls must reach a cushion"),
          ),
        );
      }
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_humanise(error))));
      }
    } finally {
      if (mounted) {
        setState(() {
          _sending = false;
          _aiming = false;
        });
      }
    }
  }

  /// Which pocket has been named for the eight. Only the eight is a called
  /// shot, so this is null for everything else.
  int? _called;

  /// Whether this gesture is moving the cue ball rather than aiming.
  ///
  /// Having ball in hand must not cost you the ability to aim, which is what
  /// happens if every drag repositions the ball. Grabbing the cue ball moves
  /// it; dragging anywhere else lines the shot up — the same split a player
  /// makes with their hand on a real table.
  var _movingCueBall = false;

  /// Whether the table currently accepts input at all.
  var _playable = false;

  void _beginDrag(Offset local, pb.MatchView match, {required bool canPlace}) {
    if (!_playable) {
      return;
    }
    final world = _game.projection.toWorld(local);
    final grabbed =
        (world - _cueBall(match)).distance < TableGeometry.ballDiameter * 1.8;
    _movingCueBall = canPlace && grabbed;
    if (_movingCueBall) {
      _place(local, match);
    } else {
      _aimAt(local, match);
    }
  }

  void _continueDrag(Offset local, pb.MatchView match) {
    if (!_playable) {
      return;
    }
    if (_movingCueBall) {
      _place(local, match);
    } else {
      _aimAt(local, match);
    }
  }

  Offset _cueBall(pb.MatchView match) {
    final placing = _placing;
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

  @override
  Widget build(BuildContext context) {
    final live = _match(context);
    if (live == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    _shown = live;
    final match = _frozen ?? live;
    final rolling = _game.isAnimating;
    final yours = match.turn == widget.session.publicId;
    final over = match.phase == pb.MatchPhase.MATCH_PHASE_FINISHED;
    final canPlace = match.ballInHand && yours && !over && !rolling;
    _playable = yours && !over && !rolling;

    _game
      ..showMatch(match, yourTurn: yours)
      ..setAim(_aim, aiming: _aiming && yours && !over);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            _Banner(match: match, session: widget.session),
            Expanded(
              child: Listener(
                onPointerDown: (_) => _wake(),
                child: LayoutBuilder(
                  builder: (context, box) => GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanStart: (d) =>
                        _beginDrag(d.localPosition, match, canPlace: canPlace),
                    onPanUpdate: (d) => _continueDrag(d.localPosition, match),
                    onTapDown: (d) =>
                        _beginDrag(d.localPosition, match, canPlace: canPlace),
                    child: GameWidget<PoolGame>(game: _game),
                  ),
                ),
              ),
            ),
            if (!over && yours)
              ShotControls(
                aim: _aim,
                sending: _sending,
                rolling: rolling,
                eightIsTarget: _eightIsTarget(match),
                calledPocket: _called,
                onPower: (p) => setState(() => _aim = _aim.withPower(p)),
                onSpin: (s) => setState(() => _aim = _aim.withSpin(s)),
                onCallPocket: (p) => setState(() => _called = p),
                onShoot: () => unawaited(_shoot(match)),
              ),
            if (over)
              _Finished(api: widget.api, session: widget.session, match: match),
          ],
        ),
      ),
    );
  }

  /// The eight is the only called shot, and only once a player's group is
  /// cleared. Asking the server would be authoritative but slower than the
  /// player's thumb; getting it wrong here costs nothing, because the server
  /// refuses the shot either way.
  bool _eightIsTarget(pb.MatchView match) {
    if (match.myGroup == pb.BallGroup.BALL_GROUP_UNSPECIFIED) {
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
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.match, required this.session});

  final pb.MatchView match;
  final Session session;

  @override
  Widget build(BuildContext context) {
    final yours = match.turn == session.publicId;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      child: Row(
        children: <Widget>[
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: chalkDim),
            onPressed: Navigator.of(context).pop,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  match.phase == pb.MatchPhase.MATCH_PHASE_FINISHED
                      ? (match.winner == session.publicId
                            ? "you won"
                            : "you lost")
                      : yours
                      ? (match.ballInHand ? "ball in hand" : "your shot")
                      : "waiting for ${match.opponent}",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(switch (match.myGroup) {
                  pb.BallGroup.BALL_GROUP_SOLIDS => "you are solids",
                  pb.BallGroup.BALL_GROUP_STRIPES => "you are stripes",
                  _ => "table is open",
                }, style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Finished extends StatelessWidget {
  const _Finished({
    required this.api,
    required this.session,
    required this.match,
  });

  final PoolApi api;
  final Session session;
  final pb.MatchView match;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: FilledButton(
      onPressed: () async {
        try {
          await api.rematch(
            session.token,
            matchId: match.matchId,
            idempotencyKey: "rematch-${DateTime.now().microsecondsSinceEpoch}",
          );
          if (context.mounted) {
            Navigator.of(context).pop();
          }
        } on Object catch (_) {
          // Rematch is idempotent; tapping again is the retry.
        }
      },
      child: const Text("rematch"),
    ),
  );
}

String _humanise(Object error) {
  final text = error.toString();
  final colon = text.lastIndexOf(": ");
  return colon >= 0 ? text.substring(colon + 2) : text;
}
