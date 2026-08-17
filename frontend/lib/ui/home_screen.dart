import "dart:async";

import "package:flutter/material.dart";
import "package:flutter/services.dart" show Clipboard, ClipboardData;
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/net/api.dart";
import "package:pool_app/state/session.dart";
import "package:pool_app/state/stores.dart";
import "package:pool_app/theme.dart";
import "package:pool_app/ui/match_screen.dart";
import "package:pool_app/ui/stats_screen.dart";

/// Everything that is not a table: who you are, who you play, and whose turn
/// it is.
///
/// Matches waiting on you come first, because that is the only thing a player
/// needs to know on opening the app.
class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.api, required this.session, super.key});

  final PoolApi api;
  final Session session;

  @override
  Widget build(BuildContext context) {
    final waiting = context.state(yourTurn);
    final live = context.state(liveMatches);
    final people = context.state(friends);
    final online = context.state(connected);
    final theirs = live
        .where((m) => m.turn != session.publicId)
        .toList(growable: false);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: <Widget>[
            _Identity(session: session, online: online),
            const SizedBox(height: 28),
            _NewMatch(api: api, session: session),
            if (waiting.isNotEmpty) ...<Widget>[
              const SizedBox(height: 28),
              const _Heading("your turn"),
              for (final pb.MatchView match in waiting)
                _MatchTile(api: api, session: session, match: match),
            ],
            if (theirs.isNotEmpty) ...<Widget>[
              const SizedBox(height: 28),
              const _Heading("waiting on them"),
              for (final pb.MatchView match in theirs)
                _MatchTile(api: api, session: session, match: match),
            ],
            if (people.isNotEmpty) ...<Widget>[
              const SizedBox(height: 28),
              const _Heading("people"),
              for (final lobby.Friend friend in people)
                _FriendTile(api: api, session: session, friend: friend),
            ],
            const SizedBox(height: 28),
            TextButton(
              onPressed: () => unawaited(
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => StatsScreen(api: api, session: session),
                  ),
                ),
              ),
              child: const Text("your record"),
            ),
          ],
        ),
      ),
    );
  }
}

/// Your three words, which are the whole of your identity here.
class _Identity extends StatelessWidget {
  const _Identity({required this.session, required this.online});

  final Session session;
  final bool online;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Row(
        children: <Widget>[
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: online ? const Color(0xFF3DDC84) : const Color(0xFF6B7F72),
            ),
          ),
          const SizedBox(width: 8),
          Text("you are", style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
      const SizedBox(height: 6),
      GestureDetector(
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: session.publicId));
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("copied — send it to whoever you want to play"),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        child: Row(
          children: <Widget>[
            Flexible(
              child: Text(
                session.publicId,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.copy_rounded, size: 17, color: chalkDim),
          ],
        ),
      ),
    ],
  );
}

/// Start a match by typing somebody's three words. There is no invitation to
/// accept: the match simply appears in their list.
class _NewMatch extends StatefulWidget {
  const _NewMatch({required this.api, required this.session});

  final PoolApi api;
  final Session session;

  @override
  State<_NewMatch> createState() => _NewMatchState();
}

class _NewMatchState extends State<_NewMatch> {
  final _controller = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    final typed = _controller.text.trim();
    if (typed.isEmpty || _busy) {
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final created = await widget.api.createMatch(
        widget.session.token,
        opponent: typed,
        idempotencyKey: DateTime.now().microsecondsSinceEpoch.toString(),
      );
      if (!mounted) {
        return;
      }
      _controller.clear();
      context.fire(matchObserved, created.match);
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MatchScreen(
            api: widget.api,
            session: widget.session,
            matchId: created.match.matchId,
          ),
        ),
      );
    } on Object catch (error) {
      if (mounted) {
        setState(() => _error = _humanise(error));
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      TextField(
        controller: _controller,
        autocorrect: false,
        enableSuggestions: false,
        textInputAction: TextInputAction.go,
        onSubmitted: (_) => unawaited(_start()),
        decoration: const InputDecoration(hintText: "their three words"),
      ),
      const SizedBox(height: 10),
      FilledButton(
        onPressed: _busy ? null : () => unawaited(_start()),
        child: Text(_busy ? "racking" : "break"),
      ),
      if (_error != null) ...<Widget>[
        const SizedBox(height: 8),
        Text(
          _error!,
          style: const TextStyle(color: Color(0xFFD8352A), fontSize: 13),
        ),
      ],
    ],
  );
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({
    required this.api,
    required this.session,
    required this.match,
  });

  final PoolApi api;
  final Session session;
  final pb.MatchView match;

  @override
  Widget build(BuildContext context) {
    final yours = match.turn == session.publicId;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: feltRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: yours ? const Color(0xFF1E8449) : const Color(0x1AFFFFFF),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        title: Text(
          match.opponent,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Text(
          _describe(match, session),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        trailing: Icon(
          yours ? Icons.play_arrow_rounded : Icons.hourglass_empty_rounded,
          color: yours ? const Color(0xFF3DDC84) : chalkDim,
        ),
        onTap: () => unawaited(
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => MatchScreen(
                api: api,
                session: session,
                matchId: match.matchId,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FriendTile extends StatelessWidget {
  const _FriendTile({
    required this.api,
    required this.session,
    required this.friend,
  });

  final PoolApi api;
  final Session session;
  final lobby.Friend friend;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Row(
      children: <Widget>[
        Expanded(
          child: Text(
            friend.publicId,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        if (friend.matchesAwaitingYou > 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF1E8449),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "${friend.matchesAwaitingYou}",
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
        TextButton(
          onPressed: () async {
            try {
              final created = await api.createMatch(
                session.token,
                opponent: friend.publicId,
                idempotencyKey: DateTime.now().microsecondsSinceEpoch
                    .toString(),
              );
              if (!context.mounted) {
                return;
              }
              context.fire(matchObserved, created.match);
              await Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => MatchScreen(
                    api: api,
                    session: session,
                    matchId: created.match.matchId,
                  ),
                ),
              );
            } on Object catch (_) {
              // Creating a match is idempotent and retried by tapping again;
              // there is nothing useful to say here.
            }
          },
          child: const Text("play"),
        ),
      ],
    ),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.labelSmall,
    ),
  );
}

String _describe(pb.MatchView match, Session session) => switch (match.phase) {
  pb.MatchPhase.MATCH_PHASE_FINISHED =>
    match.winner == session.publicId ? "you won" : "you lost",
  pb.MatchPhase.MATCH_PHASE_BREAK => "not broken yet",
  pb.MatchPhase.MATCH_PHASE_OPEN => "table is open",
  pb.MatchPhase.MATCH_PHASE_ASSIGNED => switch (match.myGroup) {
    pb.BallGroup.BALL_GROUP_SOLIDS => "you are solids",
    pb.BallGroup.BALL_GROUP_STRIPES => "you are stripes",
    _ => "in play",
  },
  _ => "in play",
};

/// gRPC failures arrive with a status and a sentence; the sentence is the
/// part a player can act on.
String _humanise(Object error) {
  final text = error.toString();
  final colon = text.lastIndexOf(": ");
  return colon >= 0 ? text.substring(colon + 2) : text;
}
