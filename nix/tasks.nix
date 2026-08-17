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
        hs="$(nix build --no-link --print-out-paths "$root#proto-hs")"
        dart="$(nix build --no-link --print-out-paths "$root#proto-dart")"
        rm -rf "$root/backend/pool-server/gen" "$root/frontend/lib/gen"
        mkdir -p "$root/backend/pool-server/gen" "$root/frontend/lib/gen"
        cp -r "$hs"/. "$root/backend/pool-server/gen/"
        cp -r "$dart"/. "$root/frontend/lib/gen/"
        chmod -R u+w "$root/backend/pool-server/gen" "$root/frontend/lib/gen"
        # Freezed writes a part file next to each model, so this has to happen
        # in the tree rather than in a store path. The protobuf bindings above
        # must already be there: the models refer to them.
        cd "$root/frontend"
        ${pkgs.flutter}/bin/flutter pub get >/dev/null
        ${pkgs.flutter}/bin/dart run build_runner build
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
        ${pkgs.flutter}/bin/dart format --line-length 80 frontend/lib
      '';
    };

    physics = {
      description = "Build and test the pure simulator (works on macOS)";
      body = ''
        set -euo pipefail
        root="$(git rev-parse --show-toplevel)"
        nix build --no-link --print-build-logs "$root#pool-core"
      '';
    };

    lock-web = {
      description = "Refresh the Dart lockfile and its JSON form for Nix";
      body = ''
        set -euo pipefail
        root="$(git rev-parse --show-toplevel)"
        cd "$root/frontend"
        ${pkgs.flutter}/bin/flutter pub get
        # Nix reads the lockfile as JSON: converting it here rather than at
        # evaluation time keeps the flake free of import-from-derivation,
        # which would otherwise make it unevaluable from macOS.
        ${pkgs.yq-go}/bin/yq -o=json '.' pubspec.lock > pubspec.lock.json
        echo "pubspec.lock.json refreshed — commit it"
      '';
    };

    dev-web = {
      description = "Run the frontend locally against a chosen API";
      body = ''
        set -euo pipefail
        root="$(git rev-parse --show-toplevel)"
        cd "$root/frontend"
        api="''${POOL_API:-http://localhost:8080}"
        echo "frontend on http://localhost:5123, talking to $api"
        # The API address is a page-level setting rather than a compile-time
        # constant, so it is patched into the served index.html.
        ${pkgs.gnused}/bin/sed -i.bak \
          "s|<meta name=\"pool-api\" content=\"[^\"]*\">|<meta name=\"pool-api\" content=\"$api\">|" \
          web/index.html
        trap 'mv web/index.html.bak web/index.html' EXIT
        ${pkgs.flutter}/bin/flutter run -d chrome --web-port 5123 --web-hostname 127.0.0.1
      '';
    };

    deploy = {
      description = "Build and switch the server on its host";
      body = ''
        set -euo pipefail
        # Built on the host: this machine may be aarch64-darwin, which cannot
        # produce an x86_64-linux closure.
        ssh "$POOL_HOST" "sudo nixos-rebuild switch --flake /etc/nixos"
      '';
    };
  };
}
