import "package:caffeine/caffeine.dart";
import "package:flame/game.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/game/pool_game.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/state/app.dart";
import "package:pool_app/state/lobby.dart";
import "package:pool_app/state/table.dart";
import "package:pool_app/theme.dart";
import "package:pool_app/ui/controls.dart";

/// One match: the table, and the three things you can do to it.
///
/// Shots are never animated from the response to taking one. Both players see
/// a shot because it arrives on the subscription, so there is exactly one code
/// path from a shot to the felt and no chance of the shooter and the opponent
/// seeing different things.
class TableScreen extends StatelessWidget {
  const TableScreen({super.key});

  @override
  Widget build(BuildContext context) => Caffeine(
    // The render loop, the audio context and everything the player is doing
    // to this table belong to this screen and die with it.
    scopeFactory: (context) => Caffeine.of(
      context,
    ).fork(overrides: <StoreOverride>{game, synth, cue, shot}),
    child: const _Table(),
  );
}

class _Table extends StatelessWidget {
  const _Table();

  @override
  Widget build(BuildContext context) {
    final match = context.state(shownMatch);
    if (match == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final scope = Caffeine.of(context);
    final lined = context.state(cue);
    final yours = context.state(yourShot);
    final over = context.state(finished);

    // The game is a renderer: it is handed what to draw and draws it. Its
    // identity never changes, so there is nothing here to rebuild for.
    final felt = context.state(game, listen: false)
      ..showMatch(match, yourTurn: yours)
      // The cue is drawn for any shot the player is about to take, not only
      // once they have touched the felt. An aim they cannot see is an aim
      // they cannot tell has been lost.
      ..setAim(lined.aim, aiming: yours && !over)
      ..placing = lined.placing;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            _Banner(match: match, yours: yours),
            const _Notice(),
            Expanded(
              // Pointers, raw. The felt is not competing with anything for
              // these gestures, so there is nothing for a recogniser to
              // arbitrate — only latency to add and cancellations to invent.
              child: Listener(
                behavior: HitTestBehavior.opaque,
                onPointerDown: (event) {
                  wokeUp(scope);
                  dragBegan(
                    scope,
                    Touch(pointer: event.pointer, at: event.localPosition),
                  );
                },
                onPointerMove: (event) => dragged(
                  scope,
                  Touch(pointer: event.pointer, at: event.localPosition),
                ),
                onPointerUp: (event) => dragEnded(scope, event.pointer),
                onPointerCancel: (event) => dragEnded(scope, event.pointer),
                child: GameWidget<PoolGame>(game: felt),
              ),
            ),
            if (!over && yours) const _Controls(),
            if (over) _Finished(matchId: match.matchId),
          ],
        ),
      ),
    );
  }
}

class _Controls extends StatelessWidget {
  const _Controls();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final lined = context.state(cue);
    return ShotControls(
      aim: lined.aim,
      sending: context.state(shot).sending,
      rolling: context.state(rolling),
      eightIsTarget: context.state(eightIsTarget),
      calledPocket: lined.called,
      onPower: (power) => poweredTo(scope, power),
      onSpin: (spin) => spunTo(scope, spin),
      onCallPocket: (pocket) => scope.fire(pocketCalled, pocket),
      // The cue that was drawn is the cue that is shot.
      onShoot: () => shootRequested(scope, lined),
    );
  }
}

/// Whose shot it is, and what you are playing.
class _Banner extends StatelessWidget {
  const _Banner({required this.match, required this.yours});

  final pb.MatchView match;
  final bool yours;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
    child: Row(
      children: <Widget>[
        IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: chalkDim),
          onPressed: () => goBack(Caffeine.of(context)),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(switch (match.phase) {
                pb.MatchPhase.MATCH_PHASE_FINISHED =>
                  match.winner == context.state(myWords)
                      ? "you won"
                      : "you lost",
                _ when !yours => "waiting for ${_them(match)}",
                pb.MatchPhase.MATCH_PHASE_UNSPECIFIED ||
                pb.MatchPhase.MATCH_PHASE_BREAK ||
                pb.MatchPhase.MATCH_PHASE_OPEN ||
                pb.MatchPhase.MATCH_PHASE_ASSIGNED ||
                pb.MatchPhase.MATCH_PHASE_DISMISSED =>
                  match.ballInHand ? "ball in hand" : "your shot",
              }, style: Theme.of(context).textTheme.titleMedium),
              Text(switch (match.myGroup) {
                pb.BallGroup.BALL_GROUP_SOLIDS => "you are solids",
                pb.BallGroup.BALL_GROUP_STRIPES => "you are stripes",
                pb.BallGroup.BALL_GROUP_UNSPECIFIED => "table is open",
              }, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ),
      ],
    ),
  );
}

String _them(pb.MatchView match) =>
    nameOf(publicId: match.opponent, nickname: match.opponentNickname);

/// Anything worth saying to the player. A strip rather than a snack bar: it
/// belongs to the table, and the table is what the player is looking at.
class _Notice extends StatelessWidget {
  const _Notice();

  @override
  Widget build(BuildContext context) => switch (context.state(notice)) {
    final String message => Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: feltRaised,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
    ),
    null => const SizedBox.shrink(),
  };
}

class _Finished extends StatelessWidget {
  const _Finished({required this.matchId});

  final String matchId;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: FilledButton(
      onPressed: () => rematch(Caffeine.of(context), matchId),
      child: const Text("rematch"),
    ),
  );
}
