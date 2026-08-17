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

const countRecord = Event<void>(debugLabel: "countRecord");

final record = Store<Figures>.accum((ctx) {
  ctx.on(countRecord, (_) async* {
    final me = session(ctx);
    if (me == null) {
      return;
    }
    yield const Figures.counting();
    try {
      yield Figures.counted(await api(ctx).stats(me.token));
    } on Object catch (_) {
      yield const Figures.uncounted();
    }
  }, concurrency: Concurrency.restart);
  countRecord(ctx);
  return const Figures.counting();
}, debugLabel: "record");
