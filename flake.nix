{
  description = "pool — multiplayer 8-ball";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    # Taken as a plain source tree rather than as a flake. core-flake's own
    # outputs run flake-utils.lib.eachDefaultSystem, and the `//` inside them
    # forces every default system the instant the input is referenced at all
    # — including x86_64-darwin, which nixpkgs 26.11 throws on. Consuming the
    # library by path uses exactly the same code without ever evaluating that
    # surface, and leaves nixpkgs and flake-utils under our control.
    core-flake = {
      url = "github:purplenoodlesoop/core-flake";
      flake = false;
    };
  };

  # Deliberately no import-from-derivation anywhere: core-flake's
  # `flake.output` forces every system's package values, so a single IFD makes
  # the flake unevaluable from a machine that cannot build the other systems.
  # Haskell dependencies are declared explicitly and the Dart lockfile is
  # committed as JSON.

  outputs =
    {
      nixpkgs,
      flake-utils,
      core-flake,
      ...
    }:
    let
      # aarch64-darwin is the development machine, x86_64-linux is the server
      # and CI.
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
        "aarch64-linux"
      ];

      # Hand core-flake's library a narrowed system list. Worth fixing
      # upstream with a `systems ? …` argument on evalFlake.
      flake-utils' = flake-utils // {
        lib = flake-utils.lib // {
          eachDefaultSystem = flake-utils.lib.eachSystem systems;
        };
      };

      evalFlake = import "${core-flake}/lib/evalFlake.nix" {
        inherit nixpkgs;
        flake-utils = flake-utils';
      };
    in
    evalFlake {
      perSystem =
        { ... }:
        {
          imports = [
            "${core-flake}/lib/modules/tasks.nix"
            ./nix/proto.nix
            ./nix/backend.nix
            ./nix/frontend.nix
            ./nix/tasks.nix
          ];
        };

      topLevel = {
        nixosModules = rec {
          pool = import ./nixos/module.nix;
          default = pool;
        };
      };
    };
}
