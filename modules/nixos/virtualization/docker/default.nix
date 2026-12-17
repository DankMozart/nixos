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
  };

  config = lib.mkIf cfg.enable {
    virtualisation.docker.enable = true;

    environment.systemPackages = [
      pkgs.docker-compose
    ];

    users.users = lib.genAttrs cfg.users (_: {
      extraGroups = [ "docker" ];
    });
  };
}
