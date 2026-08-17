# NixOS module for the pool server.
#
# Consumed by adding this repo as a flake input to nixos-config and passing the
# package through, matching the convention the other services on the host
# already follow.
#
# The binary serves gRPC-Web itself, so there is no proxy to configure and
# nothing else to run. Phase one exposes it on the tailnet through tsnsrv and
# needs no Cloudflare credentials at all; the public path — a cloudflared
# tunnel to api.pool.yakov.codes — is written here but disabled, so turning it
# on later is a flag rather than a rewrite.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.pool;
  inherit (lib)
    mkEnableOption
    mkOption
    mkIf
    types
    ;
in
{
  options.services.pool = {
    enable = mkEnableOption "the pool game server";

    package = mkOption {
      type = types.package;
      description = "The pool-server package to run.";
    };

    port = mkOption {
      type = types.port;
      default = 8080;
      description = ''
        Port serving gRPC-Web to browsers. The Haskell binary speaks gRPC-Web
        natively — there is no proxy in front of it.
      '';
    };

    dataDir = mkOption {
      type = types.path;
      default = "/var/lib/pool";
      description = "Where the SQLite database lives.";
    };

    allowedOrigins = mkOption {
      type = types.listOf types.str;
      default = [ ];
      example = [ "https://pool.yakov.codes" ];
      description = ''
        Origins permitted by CORS. The frontend is served from a different
        origin than the API, so this must name it explicitly.
      '';
    };

    buildId = mkOption {
      type = types.str;
      default = "1";
      description = "This deployment's build identifier.";
    };

    minClientBuild = mkOption {
      type = types.str;
      default = "1";
      description = ''
        Oldest client build accepted. Raising this is how a service worker
        that has outlived a deploy gets told to update itself.
      '';
    };

    tailnet = {
      enable = mkEnableOption "exposing the API on the tailnet via tsnsrv" // {
        default = true;
      };

      name = mkOption {
        type = types.str;
        default = "pool-api";
        description = "Tailnet hostname for the API.";
      };
    };

    public = {
      enable = mkEnableOption ''
        the public Cloudflare tunnel. Phase two: needs a tunnel credential
        file on the host, outside this repo
      '';

      hostname = mkOption {
        type = types.str;
        default = "api.pool.yakov.codes";
        description = "Public hostname the tunnel routes to this service.";
      };

      tunnelId = mkOption {
        type = types.str;
        default = "";
        description = "Cloudflare tunnel UUID.";
      };

      credentialsFile = mkOption {
        type = types.path;
        default = "/var/lib/pool/cloudflared.json";
        description = ''
          Tunnel credentials: root-only and outside the repo, following the
          convention the other services on this host use for secrets.
        '';
      };
    };
  };

  config = mkIf cfg.enable {
    systemd.services.pool = {
      description = "pool — multiplayer 8-ball";
      wantedBy = [ "multi-user.target" ];
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];

      serviceConfig = {
        ExecStart = lib.escapeShellArgs (
          [
            (lib.getExe cfg.package)
            "--web-port"
            (toString cfg.port)
            "--database"
            "${cfg.dataDir}/pool.sqlite"
            "--build-id"
            cfg.buildId
            "--min-client-build"
            cfg.minClientBuild
          ]
          ++ lib.concatMap (origin: [
            "--allow-origin"
            origin
          ]) cfg.allowedOrigins
        );
        Restart = "on-failure";
        RestartSec = 5;

        DynamicUser = true;
        StateDirectory = "pool";

        # The service holds one SQLite file and one socket; nothing else.
        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        PrivateDevices = true;
        NoNewPrivileges = true;
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
        ];
      };
    };

    services.tsnsrv.services = mkIf cfg.tailnet.enable {
      ${cfg.tailnet.name}.toURL = "http://127.0.0.1:${toString cfg.port}";
    };

    services.cloudflared = mkIf cfg.public.enable {
      enable = true;
      tunnels.${cfg.public.tunnelId} = {
        credentialsFile = cfg.public.credentialsFile;
        ingress.${cfg.public.hostname} = "http://127.0.0.1:${toString cfg.port}";
        default = "http_status:404";
      };
    };
  };
}
