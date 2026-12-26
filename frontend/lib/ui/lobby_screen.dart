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
            const _Notice(),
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
        const _Nickname(),
        const SizedBox(height: 4),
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
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.copy_rounded, size: 15, color: chalkDim),
            ],
          ),
        ),
      ],
    );
  }
}

/// Anything the lobby needs to say — a refused withdrawal, usually.
class _Notice extends StatelessWidget {
  const _Notice();

  @override
  Widget build(BuildContext context) => switch (context.state(notice)) {
    final String message => Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 14),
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

/// What everybody else calls you. Free text and not unique: it is a label, not
/// an identity, and the three words underneath remain how anybody finds you.
class _Nickname extends StatelessWidget {
  const _Nickname();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final typed = context.state(nicknameTyped, listen: false);
    return TextField(
      controller: typed,
      textInputAction: TextInputAction.done,
      style: Theme.of(context).textTheme.titleMedium,
      // Deliberately the same shape as the field below it. That one is
      // instantly recognisable as somewhere you type, and this was not —
      // rendered large and bare it read as a heading, which nobody taps.
      decoration: const InputDecoration(
        hintText: "add a nickname",
        suffixIcon: Icon(Icons.edit_rounded, size: 18, color: chalkDim),
        suffixIconConstraints: BoxConstraints(minWidth: 40, minHeight: 24),
      ),
      onSubmitted: (name) => nicknameChosen(scope, name),
      onTapOutside: (_) {
        FocusManager.instance.primaryFocus?.unfocus();
        // Only if it actually changed: pressing done and then tapping away
        // would otherwise send the same name twice, and the second one is a
        // request that can fail for no reason anybody can act on.
        if (typed.text.trim() != context.state(myNickname, listen: false)) {
          nicknameChosen(scope, typed.text);
        }
      },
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
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final asking = context.state(confirming) == match.matchId;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: feltRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: yours ? const Color(0xFF1E8449) : const Color(0x1AFFFFFF),
        ),
      ),
      child: Column(
        children: <Widget>[
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
            // The nickname, when there is one. A list of three-word ids is a
            // list nobody can read: the whole point of a nickname is to know
            // whose game this is at a glance.
            title: Text(
              nameOf(
                publicId: match.opponent,
                nickname: match.opponentNickname,
              ),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              _describe(match, context.state(myWords)),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  yours
                      ? Icons.play_arrow_rounded
                      : Icons.hourglass_empty_rounded,
                  color: yours ? const Color(0xFF3DDC84) : chalkDim,
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  color: chalkDim,
                  tooltip: match.dismissable ? "withdraw" : "resign",
                  onPressed: () => askToRemove(scope, match.matchId),
                ),
              ],
            ),
            onTap: () => openMatch(scope, match.matchId),
          ),
          if (asking) _ConfirmRemoval(match: match),
        ],
      ),
    );
  }
}

/// Asking before a match disappears. Withdrawing costs nothing; resigning
/// hands the other player the win, so it says so rather than hiding behind a
/// bin icon.
class _ConfirmRemoval extends StatelessWidget {
  const _ConfirmRemoval({required this.match});

  final pb.MatchView match;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final them = nameOf(
      publicId: match.opponent,
      nickname: match.opponentNickname,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 6),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              match.dismissable
                  ? "withdraw — nobody has shot yet"
                  : "resign — $them wins",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          TextButton(
            onPressed: () => keepMatch(scope),
            child: const Text("keep"),
          ),
          TextButton(
            onPressed: () => removeMatch(scope, match.matchId),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFD8352A),
            ),
            child: Text(match.dismissable ? "withdraw" : "resign"),
          ),
        ],
      ),
    );
  }
}

class _FriendTile extends StatelessWidget {
  const _FriendTile({required this.friend});

  final lobby.Friend friend;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final asking = context.state(forgetting) == friend.publicId;
    final waiting = context.state(awaiting)[friend.publicId] ?? 0;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  nameOf(publicId: friend.publicId, nickname: friend.nickname),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              if (waiting > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E8449),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "$waiting",
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              TextButton(
                onPressed: () => challenge(scope, friend.publicId),
                child: const Text("play"),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                color: chalkDim,
                tooltip: "forget",
                onPressed: () => askToForget(scope, friend.publicId),
              ),
            ],
          ),
          if (asking) _ConfirmForgetting(friend: friend),
        ],
      ),
    );
  }
}

/// Asking before somebody is dropped. Their three words are how they are
/// reached, and a nickname is showing instead of them, so this is worth one
/// tap of hesitation.
class _ConfirmForgetting extends StatelessWidget {
  const _ConfirmForgetting({required this.friend});

  final lobby.Friend friend;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              "forget ${friend.publicId}?",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          TextButton(
            onPressed: () => keepFriend(scope),
            child: const Text("keep"),
          ),
          TextButton(
            onPressed: () => forgetFriend(scope, friend.publicId),
            child: const Text("forget"),
          ),
        ],
      ),
    );
  }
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
    pb.BallGroup.BALL_GROUP_UNSPECIFIED => "in play",
  },
  pb.MatchPhase.MATCH_PHASE_UNSPECIFIED ||
  pb.MatchPhase.MATCH_PHASE_DISMISSED => "in play",
};
