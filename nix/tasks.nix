# Every operation in this repo is a declared task, exposed both as
# `nix run .#<task>` and as a command on the dev shell's PATH. Nothing is ever
# invoked from the machine's own toolchain.
{ pkgs, ... }:
{
  tasks = {
    codegen = {
      description = "Materialise generated protobuf code into the tree for editors";
      body = ''
        set -euo pipefail
        root="$(git rev-parse --show-toplevel)"
        hs="$(nix build --no-link --print-out-paths --accept-flake-config "$root#proto-hs")"
        dart="$(nix build --no-link --print-out-paths --accept-flake-config "$root#proto-dart")"
        rm -rf "$root/backend/pool-server/gen" "$root/frontend/lib/gen"
        mkdir -p "$root/backend/pool-server/gen" "$root/frontend/lib/gen"
        cp -r "$hs"/. "$root/backend/pool-server/gen/"
        cp -r "$dart"/. "$root/frontend/lib/gen/"
        chmod -R u+w "$root/backend/pool-server/gen" "$root/frontend/lib/gen"
        echo "generated code materialised (not committed — see .gitignore)"
      '';
    };

    fmt = {
      description = "Format Nix, Haskell, Dart and protobuf sources";
      body = ''
        set -euo pipefail
        root="$(git rev-parse --show-toplevel)"
        cd "$root"
        ${pkgs.nixfmt-rfc-style}/bin/nixfmt flake.nix nix/*.nix nixos/*.nix
        ${pkgs.buf}/bin/buf format -w
        find backend -name '*.hs' -not -path '*/gen/*' -print0 \
          | xargs -0 ${pkgs.haskellPackages.ormolu}/bin/ormolu --mode inplace
        if [ -d frontend/lib ]; then
          ${pkgs.dart}/bin/dart format frontend/lib frontend/test 2>/dev/null || true
        fi
      '';
    };

    physics = {
      description = "Build and test the pure simulator (works on macOS)";
      body = ''
        set -euo pipefail
        root="$(git rev-parse --show-toplevel)"
        nix build --accept-flake-config --no-link --print-build-logs "$root#pool-core"
      '';
    };
  };
}
