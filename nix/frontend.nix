# The Flutter side.
#
# `buildFlutterApplication` is Linux-only in nixpkgs — its source says
# "absolutely no mac support for now" — so the hermetic web bundle is produced
# on Linux, by the box or by CI. Development on macOS goes through the dev
# task instead, which still takes its Flutter from Nix rather than the
# machine's PATH.
{
  pkgs,
  lib,
  config,
  ...
}:
let
  # The lockfile is committed as JSON rather than read through
  # `autoPubspecLock`, which would be import-from-derivation — and a single
  # IFD anywhere makes this flake unevaluable on macOS. `nix run .#lock-web`
  # regenerates it.
  lockJson = ../frontend/pubspec.lock.json;
  frontendExists = builtins.pathExists lockJson;
  linuxOnly = pkgs.stdenv.hostPlatform.isLinux;

  # Frontend source with the generated Dart protobuf bindings grafted in.
  frontendSrc = pkgs.runCommand "pool-frontend-src" { } ''
    cp -r ${lib.cleanSource ../frontend} $out
    chmod -R u+w $out
    mkdir -p $out/lib/gen
    cp -r ${config.flake.packages.proto-dart}/. $out/lib/gen/
  '';

  pool-web = pkgs.flutter.buildFlutterApplication {
    pname = "pool-web";
    version = "0.1.0";
    src = frontendSrc;
    pubspecLock = lib.importJSON lockJson;
    targetFlutterPlatform = "web";

    # Freezed's part files are committed rather than generated here: `dart run`
    # resolves through pub, which needs a network the sandbox does not have,
    # and build_runner is a dev dependency that is not runnable inside it. The
    # same reason pubspec.lock.json is committed. `nix run .#codegen` refreshes
    # them, and forgetting to is a compile error rather than a silent drift —
    # a model whose fields have changed no longer matches its generated mixin.

    # The bundle that ships is the bundle whose tests passed. Deploying is the
    # only path that produces one, so this is the only place the check is worth
    # anything — a suite that is run somewhere else can be green while the
    # thing being uploaded is not.
    doCheck = true;
    checkPhase = ''
      runHook preCheck
      flutter test
      runHook postCheck
    '';
  };
in
{
  flake.packages = lib.optionalAttrs (linuxOnly && frontendExists) {
    inherit pool-web;
  };
}
