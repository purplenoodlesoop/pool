import "package:caffeine/caffeine.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/state/app.dart";

part "record.freezed.dart";

/// Your lifetime figures.
///
/// The counters come from the server, which folds each shot into them as it
/// adjudicates — replaying a hundred matches to work out a pot percentage
/// would be correct and far too slow. The store is bound to the scope of the
/// screen that shows it, so opening the screen is what fetches them and
/// leaving is what forgets them.
@freezed
sealed class Figures with _$Figures {
  const factory Figures.counting() = Counting;

  const factory Figures.counted(lobby.GetStatsResponse figures) = Counted;

  const factory Figures.uncounted() = Uncounted;
}

final countRecord = Event<void>();

final record = Store<Figures>.accum((ctx) {
  ctx.on(countRecord).restart((_) async* {
    final me = session(ctx);
    if (me == null) {
      return;
    }
    yield (_) => const Figures.counting();
    try {
      final awaited = await api(ctx).stats(me.token);
      yield (_) => Figures.counted(awaited);
    } on Object catch (_) {
      yield (_) => const Figures.uncounted();
    }
  });
  countRecord(ctx);
  return const Figures.counting();
});
