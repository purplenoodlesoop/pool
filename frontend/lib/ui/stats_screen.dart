import "package:flutter/material.dart";
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/net/api.dart";
import "package:pool_app/state/session.dart";
import "package:pool_app/theme.dart";

/// Your record.
///
/// Everything is kept forever, so these are lifetime figures. The counters
/// come from the server, which folds each shot into them as it adjudicates —
/// replaying a hundred matches to work out a pot percentage would be correct
/// and far too slow.
class StatsScreen extends StatelessWidget {
  const StatsScreen({required this.api, required this.session, super.key});

  final PoolApi api;
  final Session session;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: feltDeep,
      title: Text(
        "your record",
        style: Theme.of(context).textTheme.titleMedium,
      ),
    ),
    body: FutureBuilder<lobby.GetStatsResponse>(
      future: api.stats(session.token),
      builder: (context, snapshot) {
        final error = snapshot.error;
        if (error != null) {
          return Center(
            child: Text(
              "could not load your record",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        }
        final data = snapshot.data;
        if (data == null) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        final s = data.stats;
        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
          children: <Widget>[
            _Row("matches", "${s.matchesPlayed}"),
            _Row("won", "${s.matchesWon}"),
            _Row("lost", "${s.matchesLost}"),
            const SizedBox(height: 18),
            _Row("pot percentage", "${(s.potPercentage * 100).round()}%"),
            _Row("longest run", "${s.longestRun}"),
            _Row("break and runs", "${s.breakAndRuns}"),
            _Row("fouls", "${s.fouls}"),
            _Row("average power", "${(s.averagePower * 100).round()}%"),
            _Row(
              "cue ball travelled",
              "${s.cueBallDistance.toStringAsFixed(1)} m",
            ),
            if (data.headToHead.isNotEmpty) ...<Widget>[
              const SizedBox(height: 26),
              Text(
                "HEAD TO HEAD",
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 6),
              for (final lobby.HeadToHead h in data.headToHead)
                _Row(h.opponentPublicId, "${h.won}–${h.lost}"),
            ],
          ],
        );
      },
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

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
