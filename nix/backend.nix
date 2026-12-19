# The Haskell side.
#
# Split in two on purpose. `pool-core` is the pure simulator and rules engine:
# it depends on nothing but `base` and `containers`, so it builds and tests on
# every platform including aarch64-darwin. `pool-server` carries grapesy,
# beam and the generated protobuf code, and is Linux-only — grapesy reaches
# grpc-spec -> snappy-c -> crc32c, which nixpkgs marks unavailable on Apple
# silicon. Since the server deploys to x86_64-linux anyway the only thing lost
# is local iteration on the transport, while the physics — the part worth
# iterating on — stays fast to build on the development machine.
#
# Dependencies are declared explicitly rather than through `callCabal2nix`.
# That is not stylistic: core-flake's `flake.output` forces the value of
# every system's packages, so any import-from-derivation makes the flake
# impossible to evaluate from a machine that cannot build for the other
# systems. Explicit derivations keep evaluation pure and cross-platform.
{
  pkgs,
  lib,
  config,
  ...
}:
let
  hp = pkgs.haskellPackages;

  pool-core = hp.mkDerivation {
    pname = "pool-core";
    version = "0.1.0.0";
    src = lib.cleanSource ../backend/pool-core;
    isLibrary = true;
    libraryHaskellDepends = with hp; [
      base
      containers
    ];
    testHaskellDepends = with hp; [
      base
      containers
      hedgehog
    ];
    doCheck = true;
    license = lib.licenses.mit;
  };

  # The server's source with generated protobuf modules grafted in. Generated
  # code is never committed, so it is spliced at build time; the module names
  # proto-lens produces are deterministic and listed in the cabal file.
  serverSrc = pkgs.runCommand "pool-server-src" { } ''
    cp -r ${lib.cleanSource ../backend/pool-server} $out
    chmod -R u+w $out
    mkdir -p $out/gen
    cp -r ${config.flake.packages.proto-hs}/. $out/gen/
  '';

  pool-server = hp.mkDerivation {
    pname = "pool-server";
    version = "0.1.0.0";
    src = serverSrc;
    isLibrary = false;
    isExecutable = true;
    executableHaskellDepends = with hp; [
      base
      containers
      bytestring
      text
      time
      stm
      async
      uuid
      random
      base64-bytestring
      http-types
      http2
      wai
      warp
      case-insensitive
      grapesy
      proto-lens
      proto-lens-runtime
      beam-core
      beam-sqlite
      beam-migrate
      sqlite-simple
      optparse-applicative
      pool-core
    ];
    doCheck = false;
    license = lib.licenses.mit;
    mainProgram = "pool-server";
  };
in
{
  flake.packages =
    { inherit pool-core; }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux { inherit pool-server; };

  flake.output.checks = { inherit pool-core; };
}
