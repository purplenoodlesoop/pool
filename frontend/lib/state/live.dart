import "package:caffeine/caffeine.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:pool_app/gen/pool/v1/common.pb.dart" as pb;
import "package:pool_app/gen/pool/v1/lobby.pb.dart" as lobby;
import "package:pool_app/gen/pool/v1/play.pb.dart" as play;
import "package:pool_app/state/app.dart";
import "package:pool_app/state/tally.dart";
import "package:pure/pure.dart";

part "live.freezed.dart";

/// What the server has told us about this player, and the connection that
/// keeps telling us.
///
/// The subscription is the only source of truth for match state: a shot taken
/// here and a shot taken by an opponent arrive by exactly the same path, so
/// there is no second code path to keep in step. It lives in a store rather
/// than a widget because it is a consequence of having an identity, not of
/// anything being on screen — and because a scope cancels it on disposal
/// without anybody remembering to.
@freezed
abstract class Live with _$Live {
  const Live._();

  const factory Live({
    /// Whether the subscription is established. Drives the connection dot and
    /// nothing else: play is unaffected by being offline except that shots
    /// cannot be sent.
    required bool online,

    /// Every match, most recently touched first. Match views arrive complete
    /// rather than as deltas, so applying one is a replacement.
    required List<pb.MatchView> matches,
    required List<lobby.Friend> friends,

    /// What this player has chosen to be called, empty if nothing.
    required String nickname,
  }) = _Live;

  static const dark = Live(
    online: false,
    matches: <pb.MatchView>[],
    friends: <lobby.Friend>[],
    nickname: "",
  );

  Live get up => copyWith(online: true);

  Live get down => copyWith(online: false);

  Live withMatches(Iterable<pb.MatchView> all) => copyWith(
    matches:
        (List<pb.MatchView>.of(all)
              ..sort((a, b) => b.updatedAtMs.compareTo(a.updatedAtMs)))
            .pipe(List<pb.MatchView>.unmodifiable),
  );

  Live withFriends(Iterable<lobby.Friend> all) =>
      copyWith(friends: List<lobby.Friend>.unmodifiable(all));

  Live withoutFriend(String publicId) => withFriends(
    this.friends.where((f) => f.publicId != publicId),
  );

  // Freezed puts the fields on the generated mixin rather than in this class,
  // so an unqualified `matches` here resolves to the store of that name below
  // instead of to the field. Hence `this`.
  Live withMatch(pb.MatchView one) {
    final all = this.matches;
    final index = all.indexWhere((m) => m.matchId == one.matchId);
    return withMatches(
      index < 0
          ? <pb.MatchView>[...all, one]
          : <pb.MatchView>[...all.take(index), one, ...all.skip(index + 1)],
    );
  }

  Live without(String matchId) => copyWith(
    matches: List<pb.MatchView>.unmodifiable(
      this.matches.where((m) => m.matchId != matchId),
    ),
  );

  pb.MatchView? operator [](String matchId) {
    for (final match in this.matches) {
      if (match.matchId == matchId) {
        return match;
      }
    }
    return null;
  }
}

/// A shot somebody took, paired with the table as it stood when it was struck.
///
/// The protocol sends the trajectory and the state it produced; the state it
/// replaced is what the open table has to keep showing while the balls roll,
/// and only the store that holds the matches knows it. Pairing them here means
/// the table cannot be beaten to the answer by its own event queue.
@freezed
abstract class ShotArrived with _$ShotArrived {
  const factory ShotArrived({
    required play.ShotPlayed shot,
    required pb.MatchView? before,
  }) = _ShotArrived;
}

const shotArrived = Event<ShotArrived>(debugLabel: "shotArrived");

/// The opponent moving their cue. Lossy and cosmetic.
const presenceObserved = Event<play.Presence>(debugLabel: "presenceObserved");

/// A match learned about other than through the subscription — the one you
/// just started. The subscription will say the same thing a moment later; this
/// is only so that the table can be opened without waiting for it.
const matchNoticed = Event<pb.MatchView>(debugLabel: "matchNoticed");

/// Taking a match off the list. A withdrawal before anybody has shot, a
/// resignation after — the server decides which is available and says so in
/// [pb.MatchView.dismissable]; neither should happen on a single tap, so the
/// tile asks first.
/// Choose what everybody else calls you. Display only — nobody is found by
/// it, so it is neither unique nor a credential.
const nicknameChosen = Event<String>(debugLabel: "nicknameChosen");

const askToRemove = Event<String>(debugLabel: "askToRemove");
const keepMatch = Event<void>(debugLabel: "keepMatch");
const removeMatch = Event<String>(debugLabel: "removeMatch");

/// Taking somebody off the friends list.
///
/// Asked about first, for the same reason a match is: three words are how
/// anybody is reached, and a nickname hides them. Forgetting somebody you
/// cannot name again is not undoable by typing.
const askToForget = Event<String>(debugLabel: "askToForget");
const keepFriend = Event<void>(debugLabel: "keepFriend");
const forgetFriend = Event<String>(debugLabel: "forgetFriend");

/// Whose removal from the friends list is being confirmed, if anybody's.
final forgetting = Store<String?>.accum((ctx) {
  ctx
    ..on(askToForget, (publicId) async* {
      yield publicId;
    })
    ..on(keepFriend, (_) async* {
      yield null;
    })
    ..on(forgetFriend, (_) async* {
      yield null;
    });
  return null;
}, debugLabel: "forgetting");

/// The match whose removal is being confirmed, if any.
final confirming = Store<String?>.accum((ctx) {
  ctx
    ..on(askToRemove, (matchId) async* {
      yield matchId;
    })
    ..on(keepMatch, (_) async* {
      yield null;
    })
    ..on(removeMatch, (_) async* {
      yield null;
    });
  return null;
}, debugLabel: "confirming");

const _dial = Event<void>(debugLabel: "dial");
const _redial = Event<void>(debugLabel: "redial");

const _retry = Duration(seconds: 3);

final live = Store<Live>.accum((ctx) {
  ctx
    ..on(matchNoticed, (view) async* {
      yield ctx.current.withMatch(view);
    })
    ..on(nicknameChosen, (name) async* {
      final me = session(ctx);
      if (me == null) {
        return;
      }
      try {
        // The server trims it and hands back what it stored, so what is shown
        // here is what everyone else will see rather than what was typed.
        final stored = await api(ctx).setNickname(me.token, name);
        yield ctx.current.copyWith(nickname: stored.nickname);
      } on Object catch (error) {
        noticed(ctx, humanise(error));
      }
    })
    ..on(forgetFriend, (publicId) async* {
      final me = session(ctx);
      if (me == null) {
        return;
      }
      // Dropped here as well as on the server: the friends list is fetched
      // rather than pushed, so nothing would otherwise say it had gone until
      // the next time the app started.
      try {
        await api(ctx).removeFriend(me.token, publicId);
        yield ctx.current.withoutFriend(publicId);
      } on Object catch (error) {
        noticed(ctx, humanise(error));
      }
    })
    ..on(removeMatch, (matchId) async* {
      final me = session(ctx);
      final match = ctx.current[matchId];
      if (me == null || match == null) {
        return;
      }
      final client = api(ctx);
      try {
        // Take the outcome from the answer rather than waiting to be told.
        // Both of these also broadcast, but a player who resigns while the
        // subscription happens to be down would otherwise watch the match sit
        // there as though nothing had happened.
        if (match.dismissable) {
          await client.dismissMatch(me.token, matchId);
          yield ctx.current.without(matchId);
        } else {
          final over = await client.resign(me.token, matchId);
          yield ctx.current.withMatch(over.after);
        }
      } on Object catch (error) {
        noticed(ctx, humanise(error));
      }
    })
    ..on(
      _redial,
      (_) async* {
        await Future<void>.delayed(_retry);
        _dial(ctx);
      },
      // One retry pending at a time, however many ways a connection can fail.
      concurrency: Concurrency.drop,
    )
    ..on(
      _dial,
      (_) async* {
        final me = session(ctx);
        if (me == null) {
          return;
        }
        final client = api(ctx);
        try {
          await for (final event in client.subscribe(me.token)) {
            switch (event.whichEvent()) {
              case play.SubscribeResponse_Event.matchUpdated:
                final view = event.matchUpdated;
                final stranger = ctx.current[view.matchId] == null;
                yield ctx.current.withMatch(view);
                // Being challenged is how you learn that somebody exists, and
                // friendship is mutual — but the list is fetched rather than
                // pushed, so a new opponent would otherwise not appear until
                // the next launch.
                if (stranger) {
                  final refreshed = await client.listFriends(me.token);
                  yield ctx.current.withFriends(refreshed.friends);
                }
              case play.SubscribeResponse_Event.shotPlayed:
                final played = event.shotPlayed;
                shotArrived(
                  ctx,
                  ShotArrived(
                    shot: played,
                    before: ctx.current[played.matchId],
                  ),
                );
                yield ctx.current.withMatch(played.after);
              case play.SubscribeResponse_Event.presence:
                presenceObserved(ctx, event.presence);
              case play.SubscribeResponse_Event.ready:
                yield ctx.current.up;
                // What the subscription does not carry: the friends list,
                // this player's own name, and matches already finished.
                //
                // Fetched here rather than before subscribing, so that being
                // connected depends on the connection and on nothing else —
                // three round trips in front of it is three round trips of
                // looking offline. Awaiting inside the loop pauses the stream,
                // so whatever arrives meanwhile is applied after this and wins,
                // which is the order that keeps the newer state.
                final me2 = await client.whoami(me.token);
                final people = await client.listFriends(me.token);
                final all = await client.listMatches(
                  me.token,
                  includeFinished: true,
                );
                yield ctx.current
                    .copyWith(nickname: me2.nickname)
                    .withFriends(people.friends)
                    .withMatches(all.matches);
              case play.SubscribeResponse_Event.notSet:
                // A keepalive, so intermediaries do not reap a connection
                // waiting on the opponent's next move.
                break;
            }
          }
        } on Object catch (error) {
          // Refusing this build is the one failure that retrying cannot fix.
          if (isOutdated(error)) {
            outdated(ctx);
            yield ctx.current.down;
            return;
          }
          // Every other failure is the same failure: the stream is gone.
          // Re-subscribing replays current state, so there is nothing to
          // reconcile and no missed-event window to worry about.
        }
        yield ctx.current.down;
        _redial(ctx);
      },
      // One connection at a time. Re-dialling replaces the one in flight, and
      // the scope cancels it outright when the identity goes away.
      concurrency: Concurrency.restart,
    )
    // A new identity is a new everything.
    ..on(session, (_) async* {
      _dial(ctx);
    });
  _dial(ctx);
  return Live.dark;
}, debugLabel: "live");

/// Everything that belongs to one signed-in player.
///
/// The set a scope forks must contain every store derived from the stores it
/// forks, or the derived ones stay owned by the root and evaluating them
/// builds a second copy of everything underneath — including a second [live],
/// with its own subscription and its own idea of the match list. Events reach
/// every scope, so both copies act on each one, and the screen reads only one
/// of them.
///
/// That is what made resigning look like it did nothing. Two [live] stores
/// each sent their own resign; the first won, the second was told the match
/// was already over and so never updated its list — and the lobby was reading
/// whichever of the two had lost.
final sessionStores = <StoreOverride>{
  live,
  confirming,
  forgetting,
  matches,
  awaiting,
  myNickname,
  myName,
  friends,
  online,
  playing,
  yourTurn,
  theirTurn,
};

final matches = live.select((it) => it.matches, debugLabel: "matches");

/// How many matches are waiting on this player, per opponent.
///
/// Counted here rather than sent. The server can answer this too — it has the
/// same matches — but then there are two answers, and the one on the friend
/// list is a photograph: nothing re-fetches a friend list, so it went on
/// claiming a game was waiting for hours after that game had been won. A
/// count taken from the list the player is looking at cannot disagree with it.
final Store<Map<String, int>> awaiting = Store.derive(
  (source) => tallyAwaiting(matches(source), myWords(source)),
  debugLabel: "awaiting",
);

/// This player's nickname, and the name to show for them anywhere.
final myNickname = live.select((it) => it.nickname, debugLabel: "myNickname");

final myName = Store<String>.derive(
  (source) => nameOf(publicId: myWords(source), nickname: myNickname(source)),
  debugLabel: "myName",
);

final friends = live.select((it) => it.friends, debugLabel: "friends");

final online = live.select((it) => it.online, debugLabel: "online");

/// Matches still being played, most recently touched first.
final playing = Store<List<pb.MatchView>>.derive(
  (source) => matches(source)
      .where(
        (m) =>
            m.phase != pb.MatchPhase.MATCH_PHASE_FINISHED &&
            m.phase != pb.MatchPhase.MATCH_PHASE_DISMISSED,
      )
      .pipe(List<pb.MatchView>.unmodifiable),
  debugLabel: "playing",
);

/// Matches waiting on this player. The count the lobby leads with, because it
/// is the only thing a player actually needs to know on opening the app.
final yourTurn = Store<List<pb.MatchView>>.derive((source) {
  final me = myWords(source);
  return playing(
    source,
  ).where((m) => m.turn == me).pipe(List<pb.MatchView>.unmodifiable);
}, debugLabel: "yourTurn");

final theirTurn = Store<List<pb.MatchView>>.derive((source) {
  final me = myWords(source);
  return playing(
    source,
  ).where((m) => m.turn != me).pipe(List<pb.MatchView>.unmodifiable);
}, debugLabel: "theirTurn");
