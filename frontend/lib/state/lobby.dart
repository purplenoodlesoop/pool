import "package:caffeine/caffeine.dart";
import "package:flutter/widgets.dart" show TextEditingController;
import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/state/app.dart";
import "package:pool_app/state/live.dart";

part "lobby.freezed.dart";

/// Starting a match, which is the only thing the lobby does that can fail.

/// Somebody's three words, typed. A controller is a resource with a lifetime,
/// which is exactly what a store with a dispose handler is for — and it is why
/// the lobby needs no state of its own.
final opponentTyped = Store<TextEditingController>.accum((ctx) {
  final controller = TextEditingController();
  ctx.on(ctx.dispose, (_) async* {
    controller.dispose();
  });
  return controller;
}, debugLabel: "opponentTyped");

/// The nickname being typed. Seeded from the server's copy the first time it
/// arrives and left alone after that, so it never overwrites what is being
/// typed.
final nicknameTyped = Store<TextEditingController>.accum((ctx) {
  final controller = TextEditingController();
  ctx
    ..on(myNickname, (name) async* {
      if (controller.text.isEmpty) {
        controller.text = name;
      }
    })
    ..on(ctx.dispose, (_) async* {
      controller.dispose();
    });
  return controller;
}, debugLabel: "nicknameTyped");

@freezed
abstract class Challenge with _$Challenge {
  const factory Challenge({
    /// A match is being created. There is no invitation to accept, so this is
    /// the whole of the wait.
    required bool racking,

    /// Why the last attempt did not take — an unknown opponent, usually.
    required String? refused,
  }) = _Challenge;

  static const idle = Challenge(racking: false, refused: null);
}

/// Challenge whoever the payload names. Fired with the three words rather than
/// read off a field, so a friend tile and the text box are the same call.
const challenge = Event<String>(debugLabel: "challenge");

/// Play the same opponent again, from a finished match.
const rematch = Event<String>(debugLabel: "rematch");

final challenging = Store<Challenge>.accum((ctx) {
  ctx
    ..on(
      challenge,
      (words) async* {
        final me = session(ctx);
        final opponent = words.trim();
        if (me == null || opponent.isEmpty) {
          return;
        }
        yield const Challenge(racking: true, refused: null);
        try {
          final created = await api(ctx).createMatch(
            me.token,
            opponent: opponent,
            idempotencyKey: idempotencyKey(),
          );
          opponentTyped(ctx).clear();
          matchNoticed(ctx, created.match);
          openMatch(ctx, created.match.matchId);
          yield Challenge.idle;
        } on Object catch (error) {
          yield Challenge(racking: false, refused: humanise(error));
        }
      },
      // Creating a match is idempotent, but a second one while the first is
      // still in flight would rack a second table.
      concurrency: Concurrency.drop,
    )
    ..on(rematch, (matchId) async* {
      final me = session(ctx);
      if (me == null) {
        return;
      }
      try {
        final again = await api(
          ctx,
        ).rematch(me.token, matchId: matchId, idempotencyKey: idempotencyKey());
        matchNoticed(ctx, again.match);
        openMatch(ctx, again.match.matchId);
      } on Object catch (error) {
        noticed(ctx, humanise(error));
      }
    }, concurrency: Concurrency.drop);
  return Challenge.idle;
}, debugLabel: "challenging");
