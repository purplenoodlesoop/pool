# pool — specification

Multiplayer 8-ball pool. Haskell backend, Flutter+Flame frontend, gRPC transport,
SQLite. This document is the source of truth: if the code disagrees with it,
the code is wrong.

## 0. Non-negotiables

1. **Everything is built and run through Nix.** No `ghc`, `cabal`, `flutter`,
   `dart`, `protoc`, or `buf` invoked from a machine's PATH. Every command is a
   `core-flake` task, exposed as `nix run .#<task>` and present in the dev shell.
2. **No compromise in the transport layer.** No proxies, no sidecars, no C FFI.
3. **The server owns all truth.** The client renders and collects input; it
   computes no physics and adjudicates no rules.
4. **No slop.** Derive, abstract, reuse. Duplicated structure is a defect.
5. **There is no v2.** Anything worth having is in scope now.

## 1. Product

A 1v1 8-ball pool game. Top-down 2D presented pseudo-3D. Portrait only.
Mobile-first PWA, installed to the home screen on iOS and Android, also playable
in a desktop browser. No accounts, no usernames, no passwords.

## 2. Identity

- A player is a **secret token** (opaque, 256-bit, generated server-side) held in
  `localStorage`, plus a **public ID**: three words from the EFF long wordlist,
  English only, e.g. `tulip-badger-anvil`. 7776³ ≈ 4.7×10¹¹.
- Input is case- and separator-insensitive.
- The public ID identifies you to others and is safe to share. The secret token
  authenticates you and is never displayed except through export.
- **Device transfer** is a QR code encoding the secret. Scanning it on a second
  device adopts the identity. No other recovery exists: lose the token with no
  export and the identity is gone.
- The ID is minted on first launch, server-side, with a uniqueness check.
  **Minting retries before it despairs** — a short doubling backoff, a few
  attempts, and only then the failure screen. It is the one request with
  nothing behind it: if it fails there is no app, only a button asking the
  player to perform a backoff by hand. What sits between a phone and the
  server — a CDN deciding a request looks automated, a network handover
  mid-handshake — fails one request and not the next.
- **A nickname is display only.** A player may choose what others call them;
  it is shown wherever they appear. It is not unique, it authenticates
  nothing, and **nobody is ever found by it** — starting a match still takes
  the three words, which remain the identity. That separation is what lets the
  nickname be free text: impersonating a name gets you nothing, because the
  name is not what anybody types to reach you.
- The three words stay visible next to the nickname, since they are what
  somebody has to be given to start a match.
- No avatars.

## 3. Friends and match creation

- Server-side friend list keyed to the player. Add by entering a public ID.
- **Friendship is mutual.** Being challenged is how you learn somebody
  exists, so a match links both directions; a one-sided list would leave the
  challenged player unable to challenge back.
- Starting a match requires no acceptance. It appears in the opponent's match
  list immediately; they may **dismiss** it before their first shot.
- Unlimited simultaneous matches, including many against the same opponent.
- No block list. Dismiss is sufficient.

## 4. Match lifecycle

There is no "real-time mode" and no "async mode" — there is one state machine.
If your opponent is subscribed, they watch your shot resolve as it lands;
otherwise they see it next time they open the app.

- **No shot clock, no timeouts, no expiry, no forfeits.** A match waits forever.
- One rack per match. The player who created the match breaks. **Rematch**
  creates a new match with the break alternated. (There are no pre-assigned
  colours in 8-ball — groups are decided by play once the table is open.)
- **Resign** is allowed at any point and counts as a loss.
- Disconnection is not an event. There is nothing to recover: the client is
  stateless with respect to the match, and re-subscribing replays current state.
- Finished matches are retained forever and are replayable.

## 5. Rules — 8-ball

Classic WPA rules, with exactly these resolutions:

- Break: cue ball in hand **behind the head string**. A legal break drives four
  object balls to a cushion or pockets a ball; otherwise **re-rack** and re-break
  by the same player.
- Table is **open** until the first legal pot after the break. Potting on the
  break does not assign groups.
- Any foul gives the opponent **ball in hand anywhere** on the table.
- Fouls: no rail after contact, wrong ball first, no contact, cue ball pocketed,
  object ball off table, touching a ball with anything.
- **Call-shot applies only to the 8.** All other pots count as made.
- Loss conditions: potting the 8 early, potting the 8 in an uncalled pocket,
  scratching while potting the 8, knocking the 8 off the table.
- **No push-out. No three-foul rule.**
- **Racked balls touch.** Spacing them by even a tenth of a millimetre stops
  the impulse propagating through the pack as a shock: the front ball takes
  nearly everything and leaves, and the rest barely stir. A break that looks
  weak is almost always a gapped rack.
- Rack: standard triangle, 8 in the centre, one solid and one stripe in the back
  corners, remaining positions randomised from a server-generated seed stored on
  the match so any rack is exactly reproducible.

## 6. Table and physical constants

Regulation 9-foot. These values are normative:

| quantity | value |
|---|---|
| playing surface | 2540 × 1270 mm |
| ball diameter / mass | 57.15 mm / 170 g |
| corner / side pocket mouth | 114 mm / 127 mm |
| cushion nose height | 36.3 mm (0.635 × diameter) |
| head string | 635 mm from head cushion |
| gravity | 9.8 m/s² |
| sliding / rolling / spinning friction | 0.2 / 0.01 / 0.044 |
| ball–ball restitution | 0.95 |
| ball–cushion restitution / friction | 0.85 / 0.14 |

## 7. Physics

**Server-authoritative and fully analytic.**

- **Event-driven simulation** in the style of Leckie & Greenspan: solve for the
  time of the next event in closed form, advance exactly to it, resolve it,
  repeat. No fixed timestep, no numerical integration, no tunnelling, no step-size
  tuning.
- **Han (2005)** ball–cushion model, capturing spin-dependent rebound.
- **Full spin**: draw, follow, side; sliding→rolling transition; spin-induced
  throw on ball–ball contact; spin decay.
- **No cue elevation** — hence no masse and no jump shots. The cue is always
  level, so the top-down view never lies about what the ball will do.
- The simulator is a **total pure function**: `(TableState, Shot) -> ShotResult`.
  No `IO` is in scope in the physics or rules modules.

### 7.1 Wire representation of a shot

Between events, every ball's motion is closed-form. The shot result is therefore
transmitted as **piecewise-analytic motion segments**, not sampled frames:

```
Segment = { ball, t_start, t_end, state, p0, v0, a, w0, alpha }
```

- Exact, not sampled. Measured: a typical shot is 20–40 segments and 2–3 KB;
  a full-power break, the worst case, is around 200 segments and 16 KB. Frames
  sampled at 60 Hz would be an order of magnitude larger and still approximate.
- The client evaluates a polynomial at the current frame time, so rendering is
  correct at any refresh rate and scrubbing is free.
- **Ball orientation** (visible rolling of stripes and numbers) is integrated
  client-side per frame from the segment's angular velocity. It is cosmetic and
  can never affect outcomes, which is what permits the approximation.

### 7.1.1 Playback is what reveals the outcome

A shot arrives as one message carrying both the trajectory and the state it
produced. The state is authoritative and is taken immediately — the lobby needs
it whether or not a table is being watched — but the **match screen shows the
table as it stood when the shot was struck until the balls have stopped**.
Otherwise the screen announces the result over the top of the animation: the
opponent reads "your shot" while the pack is still spreading. Shot controls are
inert for the same span, for either player.

Playback is driven by frames actually rendered, and a single frame may advance a
shot by at most a fixed slice (1/20 s). A browser stops painting a window it
considers hidden — backgrounded, occluded, another desktop — and then delivers
one enormous frame when it returns; without the cap that frame steps the whole
shot at once and the watcher sees the outcome instead of the shot. Capped, a
missed shot simply plays late.

### 7.2 Event list

The shot result also carries semantic events: `(t, kind, balls, energy)` for
every cushion contact, ball–ball collision, pot and scratch. These drive
procedural sound and are the sole basis for the rules verdict — the client never
re-derives what happened.

## 8. Transport

**gRPC, served natively over both HTTP/2 and gRPC-Web by a single Haskell
binary. No Envoy, no `grpcwebproxy`, no C core.**

- `grapesy` provides the gRPC server over HTTP/2 for native clients.
- **We implement gRPC-Web ourselves.** The delta from gRPC is small and fully
  specified: identical length-prefixed framing, content type
  `application/grpc-web+proto`, trailers emitted in-band as a final frame flagged
  `0x80`, plus CORS. It shares the same handlers and the same codecs.
- **Routes are derived from the schema, never written down.** A method's path
  is `\<package>.\<Service>/\<Method>`, and every one of those three parts is
  already carried by the generated code's type families. The router reads them
  from there, so a renamed method is a type error rather than a 404 discovered
  in a browser. No string literal in the server names an RPC.
- **Every reply carries a gRPC status, including the failures.** An unknown
  method is `UNIMPLEMENTED`, not a bare 404. A response without trailers is
  reported by every gRPC-Web client as a transport error — `package:grpc` calls
  it a "potential CORS issue" — so an untyped response turns a plain version
  skew into a phantom infrastructure bug. Nothing this server says is allowed to
  be untyped.
- **Binary gRPC-Web, never base64 `-text`.** If `package:grpc`'s stock web
  transport cannot be pointed at a fetch/`ReadableStream` implementation, we
  write that transport. The 33% base64 tax is not acceptable.

### 8.1 Streaming shape

Browsers cannot do client-streaming or bidi: WebKit shipped streaming uploads
only in Technology Preview, and only `duplex: "half"`. This is a browser
constraint, not a Haskell one, and it is not worked around with WebSockets.

The game does not need bidi:

- **Downlink** — one server-stream per player, `Subscribe`, carrying events for
  *all* their matches over a single connection. Its first frame is `ready`,
  before any content: it means *connected*, and a connection exists before
  anything is said over it. Behind that marker the stream opens with the
  matches still being played — not the finished ones. A subscription carries
  play; a player who has finished a hundred games must not pay for them on
  every reconnect, and history has somewhere else to come from.
- **The connection is what the connection indicator reports.** Nothing is
  fetched ahead of `Subscribe` to decide whether the client is online. What the
  stream does not carry — the friends list, this player's own name, finished
  matches — is fetched *after* `ready` arrives, from inside the loop that reads
  the stream, so that reading pauses for the duration and later events are
  applied after the catch-up rather than racing it. Round trips in front of the
  subscription are round trips spent looking offline.
- **Uplink, commands** — unary. Shot, cue-ball placement, resign, rematch,
  dismiss. Discrete, reliable, and idempotent via a client-generated UUID.
- **Uplink, presence** — the opponent watches your cue move while you aim.
  Throttled unary at 10 Hz, latest-wins, fanned out on the downlink. It is lossy
  and cosmetic by nature; a reliable ordered stream would deliver stale frames
  with head-of-line blocking. Pool is turn-based, so at most one client per match
  emits presence at any moment.
  Payload: aim angle, draw power, spin offset, and — while ball-in-hand — the
  cue-ball position. Presence is never persisted and never affects a verdict.

## 9. Protocol

- `.proto` files under `proto/` are the **single source of truth**. Package
  `pool.v1`.
- **Three services**: `Identity`, `Lobby`, `Play`.
- Haskell code generated with `proto-lens` (grapesy's native path); Dart with
  `protoc_plugin`. Both run inside Nix from the same directory, in parallel.
- **Protobuf bindings are never committed.** `nix run .#codegen` materialises
  them into the tree for the IDE and analyser. (Freezed's part files are the one
  exception, for the reason given in §11 — the sandbox cannot produce them.)
- `buf lint`, `buf format` and `buf breaking` run in `nix flake check`.
- Style: enums carry `_UNSPECIFIED = 0`, `optional` only where absence is
  meaningful, snake_case fields, `float` on the wire (sub-micron over a 2540 mm
  table) with `double` internal to the simulator.
- Segments are `repeated Segment` messages, not columnar packed arrays —
  legibility wins at 3–5 KB.
- Errors use **idiomatic gRPC status codes**; ADTs only where no code fits.
- Stale clients send a build id and are rejected with `FAILED_PRECONDITION` plus
  a `min_client_version` detail. The client must **recognise that refusal and
  say so**: it is the one failure retrying cannot fix, and a client that treats
  it like any other dropped connection leaves the player looking at an empty
  lobby and a silent retry loop — the exact silence the build id exists to
  prevent.

## 10. Backend architecture

- **Handle pattern.** Capabilities are records of functions — `Db`, `Clock`,
  `Rng`, `Hub` — held in an environment and injected at the edge. No effect
  system. Physics and rules are pure and total, with no `IO` in scope, and are
  property-tested directly.
- **Illegal states are unrepresentable.** Match phases are phantom-typed; taking
  a shot on a match that isn't yours, or in a phase that forbids it, does not
  typecheck.
- **Database: `beam` + `beam-sqlite` + `beam-migrate`.** Schema derived from
  Haskell types, migrations generated and verified against the live database at
  startup, queries checked at compile time. No raw SQL anywhere.
- **Proto↔domain isomorphisms** are derived generically, with Template Haskell
  where that removes duplication. Proto types never leak into the domain; their
  optionality must not reach the model.
- **Lazy by default; strict only where measured.** No blanket `StrictData`.
  The simulator's inner loop allocates small numeric records in the millions,
  and strict fields on exactly those types are worth about a fifth of its
  running time — so those types carry `!` and say why. Everywhere else keeps
  Haskell's own semantics, because nothing there has been shown to need
  otherwise.

## 11. Frontend architecture

- Flutter + Flame, web target. `caffeine` for state (events, `Store.accum`,
  `Store.derive`, `Scope`), `freezed` for every data type, `pure` for
  composition, `ai_dart_linter` enforced clean.
- **All state and every effect live in stores.** A widget reads
  `context.state(...)` and fires events; it holds nothing. In particular:
  - **No `StatefulWidget`.** A resource with a lifetime — the render loop, the
    audio context, a text controller — is a store that releases it on
    `ctx.dispose`, not a `State` with a `dispose` override.
  - **No hand-rolled subscriptions, timers or retry loops.** The server stream
    is an `await for` inside a handler, cancelled by the scope that owns it.
    Throttling is `Concurrency.drop`, replacing an in-flight effect is
    `Concurrency.restart`, and a single-flight action is `drop` — not a `Timer`
    and a boolean.
  - **Scopes are the lifetime.** Root holds the client and the identity; a
    scope forked once an identity exists holds the subscription and everything
    derived from it; a scope forked per open table holds that table. Leaving a
    screen disposes its stores, so there is no teardown to forget.
  - **Laziness is respected rather than defeated.** A store comes into being
    when something reads it. Nothing is "warmed up": if a store must exist for
    an event to land, something in its dependency chain reads it, and that
    dependency is written down rather than implied.
  - **Navigation is state.** A `Destination` store drives a page-based
    `Navigator`, so a store can open a screen the moment it has something to
    show, with no `BuildContext` carried across an await.
- **The client contains no physics and no rules.** It evaluates motion-segment
  polynomials, integrates cosmetic ball orientation, and renders.
- **Every data type is a Freezed type.** No hand-rolled data classes: no
  hand-written `==`, `hashCode`, `toString` or `copyWith`, and no hand-rolled
  sealed hierarchy where a Freezed union says the same thing. Sum types —
  identity, destination, the state of a fetch — are unions of factory
  constructors and are consumed by exhaustive pattern matching, so adding a
  case is a compile error everywhere it matters rather than a silent fallthrough.
  Freezed's `copyWith` is what makes a transition a one-liner and is why no
  model needs a hand-written builder.
  The generated part files **are committed**, unlike the protobuf bindings.
  Not for want of trying: `dart run` resolves through pub, so generating them
  inside the build needs a network the sandbox does not have, and build_runner
  is a dev dependency that is not runnable there — the same wall that has
  `pubspec.lock.json` committed. `nix run .#codegen` refreshes them, and
  forgetting to is a compile error rather than a silent drift, because a model
  whose fields have changed no longer matches its generated mixin.
  This applies to data. A resource is not data: the API client, the audio
  context, the render loop and a text controller stay ordinary classes.
- **Immutable by default.** A state change produces a new value; nothing is
  updated in place. Advancing playback, rotating a ball, changing an aim — each
  is a function from a value to a value, which is also what makes them testable
  without a running game.
  Mutable state is permitted only where it names a real resource with a
  lifetime — an audio context, a subscription — or where a framework demands
  it, as Flame does for a component's transform. No type exists merely to hold
  a variable that something wanted to change.
- **Pseudo-3D**: orthographic top-down; balls as spheres via radial gradient with
  a specular highlight and a soft contact shadow offset from one fixed light;
  beveled rails with gradient lighting; pockets with inner shadow; a foreshortened
  cue with its own shadow. No perspective camera.
- **A forked scope owns a whole subgraph, never part of one.** The set a screen
  forks must include every store derived from the stores it forks. Omitting one
  does not leave it absent — it leaves a second copy at the root, built from
  root copies of everything beneath it, and events are broadcast to every
  scope, so both copies act on every event. Each such set therefore lives
  beside its stores as a named whole — `sessionStores`, `tableStores` — and a
  store added to one of those groups is added to its set in the same file,
  rather than in a widget that cannot see the dependency graph. It cost two
  distinct bugs to learn this, in two different scopes, and both presented as
  the app ignoring the player rather than as anything a stack trace would show.
  Resigning was the second: two copies of the live store each sent their own
  request, the first won, the second was told the match was already over and
  so never updated its list — and the lobby was reading the copy that lost, so
  the tile stayed exactly where it was. The table lost shots to this:
  `shownMatch` and `rolling` read the shot store and were not forked, so a tap
  on "shoot" was served twice — once by the table, sending the angle the player
  had aimed, and once by a root copy whose drags had all been discarded
  (its projection came from a game attached to no widget, so every touch mapped
  to infinity) sending the default straight up the table. Two shots raced and
  the first to land counted. The set therefore lives beside the stores, not in
  the widget, so that adding a store to the table and forgetting to fork it is
  a change in one place rather than two.
- **Aim assist**: ghost ball, line to first contact, and the resulting object-ball
  direction. Nothing further — with full spin physics, a complete predicted path
  would play the game for the user.
- Controls: drag to aim with fine adjustment, pull-back for power, a cue-ball puck
  for spin. Portrait only, table oriented vertically, cue drawn from the bottom.
- **A drag turns the cue; it does not point it.** Aiming at wherever the finger
  is put means the finger covers the thing being aimed at, and it means every
  touch throws the aim away before it can be corrected — there is no way to
  adjust a shot, only to retake it. So a drag *sweeps* the cue by the angle it
  travels about the ball, and only a tap points it somewhere outright. The
  radius that angle is divided by is floored: out at the rail the cue tracks
  the finger exactly, and in close the swing is damped rather than wild.
- **A drag never points the cue at the finger, however short it was.** Pointing
  was once offered to any touch travelling under three centimetres, which on a
  phone is about eight pixels — the size of exactly the adjustment a player
  makes while lining a shot up. So the swing they had just made by hand was
  discarded and replaced with the bearing of wherever their finger first
  landed; up the table, among the balls, that bearing is straight up it. And it
  happened on lift, once they had stopped watching the cue. A gesture must
  never be able to throw away the aim it was in the middle of making.
- **Nothing undoes a drag, including the lift.** A fingertip does roll as it
  leaves the glass, and a guard that handed back the angle from a tenth of a
  second earlier was tried. It cannot work: a slow, deliberate two-degree
  correction and a two-degree roll are the same movement, and only the player
  knows which they made. Guarding against the roll therefore discards every
  fine adjustment at the instant of making it, leaving an aim that responds
  only to fast sweeps — which is an aim that ignores exactly what aiming
  consists of. The aim is where the drag swept it, and a gesture may never take
  back what it has already shown the player.
- **The newest touch takes the cue.** Not the first, held until it lets go —
  that assumes every gesture ends in an event saying so, and a browser makes no
  such promise. A second finger, a palm along the edge of a phone, a pointer
  the page reclaims without a cancel: any of them strands a gesture that is
  never released, and a table that only accepts the holder then refuses every
  touch for the rest of the game. It refuses them silently, and the controls
  below the felt go on working, so the player is left dragging at a cue that
  will not move while everything else responds.
- **Raw pointers, not gesture recognisers.** Nothing on the felt competes for a
  touch, so there is no arena worth entering — only its costs. A recogniser
  delays the touch while it decides what kind it is, reports the point where it
  decided rather than the point that was touched, and cancels the gesture
  outright when something else wins, the browser's own long-press included.
  Pointer down, move, up and cancel are what the table listens to, and cancel
  is handled rather than ignored. The browser's context menu is switched off
  for the same reason: there is no text on a table to select.
- **Sound is synthesised procedurally** in Dart from event energy and kind. No
  audio assets — the build stays hermetic and every collision sounds different.

### 11.1 PWA shell

The app is installed to the home screen on iOS and Android and must behave like
an app once there, not like a tab.

- Web app manifest: `display: standalone`, `orientation: portrait`, name, theme
  and background colour, and a full icon set including iOS-sized icons and a
  maskable icon for Android.
- iOS requires `apple-mobile-web-app-capable`, a status-bar style, and explicit
  `apple-touch-icon` links; Flutter's default `index.html` does not emit these and
  must be replaced.
- Service worker caches the app shell so launch is instant and offline shows the
  UI rather than a browser error. **Cache version is the build id**, the same one
  §9 uses for staleness, so a rejected client and a stale cache are one problem
  with one fix.
- There is no offline play — the server owns all truth. Offline is a clearly
  rendered state, not a degraded game.

## 12. Persistence and statistics

Everything is retained forever.

- Stored: players, friend lists, matches, and the **full shot log** — for each
  shot, `(angle, power, spin, cue-ball position)` plus the rack seed. Since the
  simulator is deterministic and pure, this replays every match frame-exact at
  negligible storage cost. Trajectories are never stored.
- Statistics per player: matches played, won, lost; **head-to-head record per
  opponent**; pot percentage; break-and-run count; longest consecutive run in a
  rack; fouls; average shot power; total cue-ball distance travelled.
- A browsable history screen with full replay.

## 13. Build

- `core-flake`'s `lib.evalFlake` with the `tasks` module. Every operation is a
  declared task.
- **No import-from-derivation, anywhere.** Haskell packages are explicit
  `mkDerivation` calls rather than `callCabal2nix`, and the Dart lockfile is
  committed in a pre-converted JSON form. This is not fastidiousness: a single
  IFD makes the whole flake unevaluable from a machine that cannot build the
  derivation it wants to import, which is every evaluation from macOS of a
  Linux-only package. One IFD anywhere costs evaluation everywhere.
- Flutter via `buildFlutterApplication` with `targetFlutterPlatform = "web"`.
  **`fvm` is not in the build path** — it fetches an SDK at runtime and cannot
  work in a sandboxed derivation. It may appear in the dev shell for editor
  parity only.
- The repo exposes `nixosModules.default` and is consumed as a flake input by
  the host's system configuration.
- **Licence: MIT**, one file at the root, matching what both cabal files already
  declare.

## 14. Testing

`nix flake check` runs all of it, and CI runs exactly that — see §15.

- **Hedgehog properties on the physics**: determinism under identical inputs,
  monotonically decreasing energy, no ball ever leaves the table or overlaps
  another, no tunnelling, time strictly advances.
- **Differential testing against `pooltool`** (Apache-2.0) in a Nix-built Python
  environment: identical shots run through both simulators must agree within
  tolerance. The Haskell implementation is written from the Han and
  Leckie & Greenspan papers, not ported from their code.
  **Not built.** Written here as intent and never implemented, and a
  specification that describes tests which do not exist is worse than one that
  admits the gap — it is read as coverage. What stands in for it today is the
  property suite above; nothing cross-checks the physics against a second
  independent implementation.
- Rules engine: exhaustive unit tests over foul and win conditions.
- `buf` lint/format/breaking; `ai_dart_linter` clean; Dart unit tests.
- **The client's tests run inside the build that produces the bundle**, not
  beside it. Deploying is the only path that makes a bundle, so that is the
  only place the check is worth anything: a suite that passes somewhere else
  can be green while the thing being uploaded is not.
- **What is tested on the client is what cannot be seen by looking.** The
  screen shows a wrong number the same way it shows a right one, so the parts
  worth testing are the ones where the answer is arithmetic rather than
  appearance: how far a drag turns the cue and at what arm, that an angle
  accumulated over a drag stays inside one turn, how many matches are waiting
  on a player, and — above all — that a shot reaches its end no matter how the
  frames arrived, since a shot that never ends silently disables aiming.
  Timing is injected rather than waited for, because the interesting cases are
  the ones where wall time and frame time disagree.
- **No Flutter integration or e2e tests** — headless Chrome under Nix costs more
  than it returns, and that budget goes to physics properties instead.

## 15. Deployment

**Everything that deploys is a Nix task. CI only calls it.** A workflow that
grows logic is a second build system that nobody tests; the workflows here
install Nix, run one task, and end. Anything worth doing in a deploy is
therefore also runnable by hand, identically, from a laptop.

The API is exposed through a **Cloudflare tunnel**: the host has no public IPv4
and no open ports, and a tunnel gives TLS, DNS and IPv4 reachability without
either. It carries HTTPS and nothing else — no gRPC translation happens in it,
which is what keeps §0's second non-negotiable intact. A reverse proxy in front
of the binary would add a component that solves none of the problems this
deployment actually has.

- **API** — `cloudflared` on the host, routed to the binary on loopback. The
  tunnel credential is a root-only file placed on the host out of band; it is
  never in this repo, never in the Nix store, and never in a workflow log.
- **Frontend** — the `pool-web` bundle on Cloudflare Pages, which is a CDN and
  costs the host nothing per visitor.
- Frontend and API are **different origins**, so CORS is served by the Haskell
  binary and the API origin is baked into the bundle at build time.
- **The API deploys first, and the bundle only if it succeeded.** The two halves
  are never live at the same version simultaneously, so the only question is
  which way the skew points. A server ahead of its clients still answers every
  method they know. A bundle ahead of its server is a client calling methods
  that do not exist yet — which is how a new feature ships broken to whoever
  reloads during the gap.

### 15.1 Build identity

The build id is not decorative: it is what lets a service worker that outlived
a deploy be told to update rather than silently misread a changed message (§9).
So it is derived from the commit being deployed, stamped into the bundle at
build time and passed to the server as `--build-id`, and `--min-client-build`
is raised in the same deploy. A deploy that forgets to move it leaves stale
clients believing they are current.

## 16. Out of scope

AI opponent, practice mode, spectators, chat, ELO or leaderboards, cue elevation,
tournaments, cosmetics, monetisation, native app store builds, push
notifications.
