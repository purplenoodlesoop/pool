# NixOS module for the pool server.
#
# Consumed by adding this repo as a flake input to nixos-config and passing the
# package through, matching the convention the other services on the host
# already follow.
#
# The binary serves gRPC-Web itself, so there is no proxy to configure and
# nothing else to run beside it. Public exposure is a Cloudflare tunnel: the
# host needs no open ports and no public IPv4, and the tunnel carries HTTPS
# only — no gRPC translation happens anywhere in the path.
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
      example = [ "https://pool.example.org" ];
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
      enable = mkEnableOption "also exposing the API on a tailnet via tsnsrv";

      name = mkOption {
        type = types.str;
        default = "pool-api";
        description = "Tailnet hostname for the API.";
      };
    };

    public = {
      enable = mkEnableOption "the public Cloudflare tunnel";

      tokenFile = mkOption {
        type = types.path;
        example = "/etc/pool/tunnel-token";
        description = ''
          File holding the tunnel token, readable only by root. A path rather
          than the token itself, deliberately: anything written into this
          option would be world-readable in the Nix store and would reach the
          repository through the host configuration that sets it.

          The tunnel's routing lives in Cloudflare rather than here, so this
          file is the whole of the secret material on the host.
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

    # Run cloudflared straight from the token: a token-based tunnel takes its
    # ingress rules from Cloudflare, so there is no second copy of the routing
    # to keep in step with the dashboard.
    systemd.services.pool-tunnel = mkIf cfg.public.enable {
      description = "pool — Cloudflare tunnel";
      wantedBy = [ "multi-user.target" ];
      after = [
        "network-online.target"
        "pool.service"
      ];
      wants = [ "network-online.target" ];

      serviceConfig = {
        ExecStart = "${lib.getExe pkgs.cloudflared} tunnel --no-autoupdate run";
        # The token is read by systemd as root and handed to the process as an
        # environment variable, so it never appears in the unit file, the Nix
        # store, or a process argument list.
        EnvironmentFile = cfg.public.tokenFile;
        Restart = "always";
        RestartSec = 5;

        DynamicUser = true;
        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        PrivateDevices = true;
        NoNewPrivileges = true;
      };
    };
  };
}
