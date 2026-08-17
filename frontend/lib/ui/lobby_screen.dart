import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart" show Clipboard, ClipboardData;
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/state/app.dart";
import "package:pool_app/state/live.dart";
import "package:pool_app/state/lobby.dart";
import "package:pool_app/theme.dart";

/// Everything that is not a table: who you are, who you play, and whose turn
/// it is.
///
/// Matches waiting on you come first, because that is the only thing a player
/// needs to know on opening the app.
class LobbyScreen extends StatelessWidget {
  const LobbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final waiting = context.state(yourTurn);
    final theirs = context.state(theirTurn);
    final people = context.state(friends);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: <Widget>[
            const _Identity(),
            const SizedBox(height: 28),
            const _NewMatch(),
            if (waiting.isNotEmpty) ...<Widget>[
              const SizedBox(height: 28),
              const _Heading("your turn"),
              for (final pb.MatchView match in waiting)
                _MatchTile(match: match, yours: true),
            ],
            if (theirs.isNotEmpty) ...<Widget>[
              const SizedBox(height: 28),
              const _Heading("waiting on them"),
              for (final pb.MatchView match in theirs)
                _MatchTile(match: match, yours: false),
            ],
            if (people.isNotEmpty) ...<Widget>[
              const SizedBox(height: 28),
              const _Heading("people"),
              for (final lobby.Friend friend in people)
                _FriendTile(friend: friend),
            ],
            const SizedBox(height: 28),
            TextButton(
              onPressed: () => openRecord(Caffeine.of(context)),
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
  const _Identity();

  @override
  Widget build(BuildContext context) {
    final words = context.state(myWords);
    final up = context.state(online);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: up ? const Color(0xFF3DDC84) : const Color(0xFF6B7F72),
              ),
            ),
            const SizedBox(width: 8),
            Text("you are", style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: words));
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
                  words,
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
}

/// Start a match by typing somebody's three words. There is no invitation to
/// accept: the match simply appears in their list.
class _NewMatch extends StatelessWidget {
  const _NewMatch();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final state = context.state(challenging);
    // The controller is the same object for the life of the lobby, so there is
    // nothing here to rebuild for.
    final typed = context.state(opponentTyped, listen: false);
    void start() => challenge(scope, typed.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        TextField(
          controller: typed,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => start(),
          decoration: const InputDecoration(hintText: "their three words"),
        ),
        const SizedBox(height: 10),
        FilledButton(
          onPressed: state.racking ? null : start,
          child: Text(state.racking ? "racking" : "break"),
        ),
        if (state.refused case final String refused) ...<Widget>[
          const SizedBox(height: 8),
          Text(
            refused,
            style: const TextStyle(color: Color(0xFFD8352A), fontSize: 13),
          ),
        ],
      ],
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({required this.match, required this.yours});

  final pb.MatchView match;
  final bool yours;

  @override
  Widget build(BuildContext context) => Container(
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
        _describe(match, context.state(myWords)),
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      trailing: Icon(
        yours ? Icons.play_arrow_rounded : Icons.hourglass_empty_rounded,
        color: yours ? const Color(0xFF3DDC84) : chalkDim,
      ),
      onTap: () => openMatch(Caffeine.of(context), match.matchId),
    ),
  );
}

class _FriendTile extends StatelessWidget {
  const _FriendTile({required this.friend});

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
          onPressed: () => challenge(Caffeine.of(context), friend.publicId),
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

String _describe(pb.MatchView match, String me) => switch (match.phase) {
  pb.MatchPhase.MATCH_PHASE_FINISHED =>
    match.winner == me ? "you won" : "you lost",
  pb.MatchPhase.MATCH_PHASE_BREAK => "not broken yet",
  pb.MatchPhase.MATCH_PHASE_OPEN => "table is open",
  pb.MatchPhase.MATCH_PHASE_ASSIGNED => switch (match.myGroup) {
    pb.BallGroup.BALL_GROUP_SOLIDS => "you are solids",
    pb.BallGroup.BALL_GROUP_STRIPES => "you are stripes",
    _ => "in play",
  },
  _ => "in play",
};
