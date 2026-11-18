# pool

Multiplayer 8-ball. No accounts — you are three words.

[`SPEC.md`](SPEC.md) is the source of truth for the design. If the code
disagrees with it, the code is wrong.

## Running it

Everything goes through Nix; nothing is invoked from the machine's own
toolchain.

```
nix run .#physics     # build and test the simulator (works on macOS)
nix run .#codegen     # materialise generated protobuf and model code
nix run .#dev-web     # run the frontend locally against an API
nix run .#fmt         # format Nix, Haskell, Dart and protobuf
nix run .#lock-web    # refresh the Dart lockfile after changing dependencies
nix run .#deploy-web  # publish the web bundle to Cloudflare Pages
nix run .#deploy-api  # on the host: deploy main once its check has passed
```

Point the dev frontend wherever the API is:

```
POOL_API=https://api.example.org nix run .#dev-web
```

The deploy tasks are what CI runs; there is no logic in the workflows beyond
installing Nix and calling one of these.

## Layout

| path | what |
|---|---|
| `proto/` | the contract, and the single source of truth for both languages |
| `backend/pool-core` | the simulator and rules engine — pure, total, `base` only |
| `backend/pool-server` | storage, handlers, and gRPC-Web served natively |
| `frontend/` | Flutter + Flame client |
| `nixos/module.nix` | the NixOS service, consumed as a flake input |

## Two things worth knowing before reading the code

**The client contains no physics.** The server simulates a shot analytically
and sends the result as piecewise-constant-acceleration segments. The client
evaluates a polynomial per ball per frame, so playback is exact at any refresh
rate and a whole shot costs a few kilobytes rather than the hundreds that
sampled frames would.

**There is no proxy.** Browsers cannot speak gRPC, and the usual answer is
Envoy in front of the server. The translation is small enough to own — same
framing, a different content type, trailers sent in-band — so the Haskell
binary serves gRPC-Web itself and the deployment is one process.

## Where it stands

Playable end to end: identity, friends, matches, breaking, shooting, fouls,
turn handling, live delivery to both players, statistics.

Not yet done:

- **Native gRPC over HTTP/2.** `SPEC.md` §8 has one binary serving both
  gRPC-Web and native gRPC through grapesy. Only the gRPC-Web half is wired
  up; no non-browser client exists yet.
- **Replay.** The shot log is stored and `Lobby.GetReplay` returns it, but
  stepping through a match needs the server to re-simulate a given shot, which
  is one more RPC and a screen.
- **A frontend test suite.** The pure parts — playback, the trajectory
  evaluator, the stores — would test cleanly; none of it is pinned yet.
