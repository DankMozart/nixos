{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.rooting.packages.virtualisation.docker;
in
{
  options.rooting.packages.virtualisation.docker = {
    enable = lib.mkEnableOption "Docker";

    users = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Users with Docker access";
    };

    bip = lib.mkOption {
      type = lib.types.str;
      default = "10.250.0.1/24";
      description = "Default Docker bridge subnet";
    };

    defaultAddressPools = lib.mkOption {
      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            base = lib.mkOption {
              type = lib.types.str;
            };

            size = lib.mkOption {
              type = lib.types.int;
            };
          };
        }
      );

      default = [
        {
          base = "10.251.0.0/16";
          size = 24;
        }
      ];

      description = "Default address pools for Docker networks";
    };
  };

  config = lib.mkIf cfg.enable {
    virtualisation.docker = {
      enable = true;

      daemon.settings = {
        inherit (cfg) bip;
        default-address-pools = cfg.defaultAddressPools;
      };
    };

    environment.systemPackages = [
      pkgs.docker-compose
    ];

    users.users = lib.genAttrs cfg.users (_: {
      extraGroups = [ "docker" ];
    });
  };
}
