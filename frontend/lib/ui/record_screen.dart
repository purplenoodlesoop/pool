import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/state/app.dart";
import "package:pool_app/state/record.dart";
import "package:pool_app/theme.dart";

/// Your record. Lifetime figures, because everything is kept forever.
class RecordScreen extends StatelessWidget {
  const RecordScreen({super.key});

  @override
  Widget build(BuildContext context) => Caffeine(
    // Opening the screen is what fetches the figures; leaving forgets them.
    scopeFactory: (context) =>
        Caffeine.of(context).fork(overrides: <StoreOverride>{record}),
    child: const _Record(),
  );
}

class _Record extends StatelessWidget {
  const _Record();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: feltDeep,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded, color: chalkDim),
        onPressed: () => goBack(Caffeine.of(context)),
      ),
      title: Text(
        "your record",
        style: Theme.of(context).textTheme.titleMedium,
      ),
    ),
    body: switch (context.state(record)) {
      Counting() => const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      Uncounted() => Center(
        child: Text(
          "could not load your record",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      Counted(:final figures) => _Figures(figures: figures),
    },
  );
}

class _Figures extends StatelessWidget {
  const _Figures({required this.figures});

  final lobby.GetStatsResponse figures;

  @override
  Widget build(BuildContext context) {
    final it = figures.stats;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
      children: <Widget>[
        _Line("matches", "${it.matchesPlayed}"),
        _Line("won", "${it.matchesWon}"),
        _Line("lost", "${it.matchesLost}"),
        const SizedBox(height: 18),
        _Line("pot percentage", "${(it.potPercentage * 100).round()}%"),
        _Line("longest run", "${it.longestRun}"),
        _Line("break and runs", "${it.breakAndRuns}"),
        _Line("fouls", "${it.fouls}"),
        _Line("average power", "${(it.averagePower * 100).round()}%"),
        _Line(
          "cue ball travelled",
          "${it.cueBallDistance.toStringAsFixed(1)} m",
        ),
        if (figures.headToHead.isNotEmpty) ...<Widget>[
          const SizedBox(height: 26),
          Text("HEAD TO HEAD", style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 6),
          for (final lobby.HeadToHead h in figures.headToHead)
            _Line(
              nameOf(
                publicId: h.opponentPublicId,
                nickname: h.opponentNickname,
              ),
              "${h.won}–${h.lost}",
            ),
        ],
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Flexible(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
      ],
    ),
  );
}
