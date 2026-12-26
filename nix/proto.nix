# Protobuf codegen.
#
# `proto/` is the single source of truth. Both language bindings are generated
# inside Nix from that one directory and depend on nothing else, so they build
# in parallel and a backend change never rebuilds the frontend.
#
# Generated code is never committed. `nix run .#codegen` materialises it into
# the tree purely so editors and analysers can see it.
{
  pkgs,
  lib,
  protoc-gen-dart-adt,
  ...
}:
let
  inherit (pkgs) runCommand protobuf;
  protoc-gen-dart = protoc-gen-dart-adt.packages.${pkgs.stdenv.hostPlatform.system}.default;

  protoSrc = lib.cleanSource ../proto;

  protoFiles = "pool/v1/common.proto pool/v1/identity.proto pool/v1/lobby.proto pool/v1/play.proto";

  proto-hs =
    runCommand "pool-proto-hs"
      {
        nativeBuildInputs = [
          protobuf
          pkgs.haskellPackages.proto-lens-protoc
        ];
      }
      ''
        mkdir -p $out
        protoc \
          --plugin=protoc-gen-haskell=${pkgs.haskellPackages.proto-lens-protoc}/bin/proto-lens-protoc \
          --haskell_out=$out \
          --proto_path=${protoSrc} \
          ${protoFiles}
      '';

  proto-dart =
    runCommand "pool-proto-dart"
      {
        nativeBuildInputs = [
          protobuf
          protoc-gen-dart
        ];
      }
      ''
        mkdir -p $out
        protoc \
          --plugin=protoc-gen-dart=${protoc-gen-dart}/bin/protoc-gen-dart \
          --dart_out=grpc:$out \
          --proto_path=${protoSrc} \
          ${protoFiles}
      '';

  # `buf` guards the contract itself: style, formatting, and — because a
  # cached PWA can outlive a deploy — backwards compatibility.
  proto-check =
    runCommand "pool-proto-check"
      {
        nativeBuildInputs = [ pkgs.buf ];
      }
      ''
        cd ${../.}
        export HOME=$TMPDIR
        buf lint
        buf format --diff --exit-code
        touch $out
      '';
in
{
  flake.packages = {
    inherit proto-hs proto-dart;
  };

  flake.output.checks = {
    proto = proto-check;
  };
}
