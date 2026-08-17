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

    deploy-api = {
      description = "Switch the server on its host";
      body = ''
        set -euo pipefail
        flake="''${POOL_HOST_FLAKE:-/etc/nixos}"
        # The host pulls the new revision itself, so nothing crosses the wire
        # but the instruction — this machine may be aarch64-darwin, which
        # cannot produce an x86_64-linux closure in the first place. Run from
        # the host (as CI does), POOL_HOST is unset and it switches in place.
        # On the host itself — which is where CI runs — the switch is a single
        # unit that exists for exactly this, so the runner needs no general
        # privilege and no sudo. From a laptop it is the same two commands over
        # ssh.
        if [ -n "''${POOL_HOST:-}" ]; then
          # Expanding on this side is the point: the host is told what to run.
          # shellcheck disable=SC2029
          ssh "$POOL_HOST" "sudo nix flake update pool --flake $flake && \
            sudo nixos-rebuild switch --flake $flake"
        else
          systemctl start --wait pool-deploy.service
        fi
      '';
    };

    deploy-web = {
      description = "Publish the web bundle to Cloudflare Pages";
      body = ''
        set -euo pipefail
        : "''${CLOUDFLARE_API_TOKEN:?}" "''${CLOUDFLARE_ACCOUNT_ID:?}"
        project="''${POOL_PAGES_PROJECT:-pool}"
        api="''${POOL_API:?set POOL_API to the public API origin}"
        # Build ids are compared as strings by the server to decide whether a
        # client is too old, so they have to sort. A commit date in UTC does; a
        # revision does not. Nix derives the same value for the deployed server
        # from the flake input's lastModifiedDate, so the two agree without
        # either being told.
        build="''${POOL_BUILD_ID:-$(TZ=UTC git show -s --format=%cd --date=format-local:%Y%m%d%H%M%S HEAD)}"

        root="$(git rev-parse --show-toplevel)"
        out="$(nix build --no-link --print-out-paths "$root#pool-web")"

        # The bundle is a store path, so it is copied out before the two
        # runtime settings are stamped into it: which API to talk to, and which
        # build this is. Both are read from the page at startup precisely so
        # that one build can serve any environment.
        staged="$(mktemp -d)"
        trap 'rm -rf "$staged"' EXIT
        cp -r "$out"/. "$staged/"
        chmod -R u+w "$staged"
        ${pkgs.gnused}/bin/sed -i \
          -e "s|<meta name=\"pool-api\" content=\"[^\"]*\">|<meta name=\"pool-api\" content=\"$api\">|" \
          -e "s|<meta name=\"pool-build\" content=\"[^\"]*\">|<meta name=\"pool-build\" content=\"$build\">|" \
          "$staged/index.html"

        # Version the entry points in their URLs rather than trusting anyone to
        # revalidate them. A cached bundle from a previous deploy is not a
        # stale asset, it is a different program talking to a newer server, and
        # the host will not let a browser be argued out of its cache.
        ${pkgs.gnused}/bin/sed -i \
          "s|src=\"flutter_bootstrap.js\"|src=\"flutter_bootstrap.js?v=$build\"|" \
          "$staged/index.html"
        ${pkgs.gnused}/bin/sed -i \
          "s|\"main\.dart\.js\"|\"main.dart.js?v=$build\"|g" \
          "$staged/flutter_bootstrap.js"

        ${pkgs.wrangler}/bin/wrangler pages deploy \
          "$staged" --project-name "$project" --branch main --commit-dirty=true
      '';
    };
  };
}
