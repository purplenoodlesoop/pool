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

    # Freezed emits a part file beside each model, so the models are only
    # complete once the generator has run. It runs here rather than being
    # committed, for the same reason the protobuf bindings are not committed:
    # generated code that can drift from its source is a second source of
    # truth. `nix run .#codegen` does the same thing in the working tree so
    # that editors can see it.
    preBuild = ''
      dart run build_runner build
    '';
  };
in
{
  flake.packages = lib.optionalAttrs (linuxOnly && frontendExists) {
    inherit pool-web;
  };
}
