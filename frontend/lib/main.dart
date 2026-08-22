import "dart:async" show unawaited;

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart" show BrowserContextMenu;
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:pool_app/state/app.dart";
import "package:pool_app/state/live.dart";
import "package:pool_app/state/lobby.dart";
import "package:pool_app/state/table.dart" show openedMatch;
import "package:pool_app/theme.dart";
import "package:pool_app/ui/lobby_screen.dart";
import "package:pool_app/ui/record_screen.dart";
import "package:pool_app/ui/table_screen.dart";
import "package:web/web.dart" as web;

void main() {
  // The browser's own long-press belongs to documents, not to tables. Left
  // on, holding still to line up a shot raises a text-selection callout: the
  // phone buzzes, the page takes the touch away mid-gesture, and the cue is
  // left pointing wherever it was when the pointer stream stopped. There is
  // no text on the felt to select and nothing to offer a menu about.
  // Before the channel is used, not after: this is a platform call, and the
  // platform side of it does not exist until the binding is up. runApp would
  // have done it a line later, which is a line too late.
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(BrowserContextMenu.disableContextMenu());
  runApp(const PoolApp());
}

class PoolApp extends StatelessWidget {
  const PoolApp({super.key});

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (_) => Scope(),
    child: MaterialApp(
      title: "pool",
      debugShowCheckedModeBanner: false,
      theme: poolTheme,
      home: const _Gate(),
    ),
  );
}

/// There is nothing to sign into: either you have three words or the app is
/// getting them.
///
/// Everything that presupposes an identity is bound to a scope forked here, so
/// it comes into being with the identity and is torn down with it — including
/// the subscription, which no widget has to remember to close.
class _Gate extends StatelessWidget {
  const _Gate();

  @override
  Widget build(BuildContext context) {
    // Refused builds first: nothing else on this page can work, and none of
    // it would explain why.
    if (context.state(stale)) {
      return const _Outdated();
    }
    return switch (context.state(identity)) {
      Minting() => const _Racking(),
      Stranded(:final error) => _Unreachable(error: error),
      Known() => Caffeine(
        scopeFactory: (context) => Caffeine.of(context).fork(
          overrides: <StoreOverride>{
            ...sessionStores,
            challenging,
            opponentTyped,
            nicknameTyped,
            openedMatch,
          },
        ),
        child: const _Screens(),
      ),
    };
  }
}

/// A bundle the server will not talk to — a service worker that outlived a
/// deploy. Reloading is the whole of the fix.
class _Outdated extends StatelessWidget {
  const _Outdated();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              "there is a newer version of pool",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => web.window.location.reload(),
              child: const Text("reload"),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Where the app is, rendered from the destination rather than pushed.
///
/// A store can open a table the moment it creates one, with no context to
/// carry across an await and nothing to unwind if the screen has gone.
class _Screens extends StatelessWidget {
  const _Screens();

  @override
  Widget build(BuildContext context) {
    final where = context.state(destination);
    return Navigator(
      onDidRemovePage: (_) => goBack(Caffeine.of(context)),
      // Keyed, because that is how a page list is diffed: an unkeyed table and
      // an unkeyed record are the same page as far as the navigator can tell.
      pages: <Page<void>>[
        const MaterialPage<void>(
          key: ValueKey<String>("lobby"),
          child: LobbyScreen(),
        ),
        if (where is AtTable)
          MaterialPage<void>(
            key: ValueKey<String>(where.matchId),
            child: const TableScreen(),
          ),
        if (where is AtRecord)
          const MaterialPage<void>(
            key: ValueKey<String>("record"),
            child: RecordScreen(),
          ),
      ],
    );
  }
}

class _Racking extends StatelessWidget {
  const _Racking();

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: CircularProgressIndicator(strokeWidth: 2)),
  );
}

class _Unreachable extends StatelessWidget {
  const _Unreachable({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              "Could not reach the table.\n\n${humanise(error)}",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => establishIdentity(Caffeine.of(context)),
              child: const Text("try again"),
            ),
          ],
        ),
      ),
    ),
  );
}
