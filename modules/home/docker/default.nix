{ config, systemConfig, lib, ... }:

let
  cfg = config.rooting.docker.client;
  proxy = systemConfig.networking.proxy;
in
{
  options.rooting.docker.client.enable =
    lib.mkEnableOption "Docker client configuration";

  config = lib.mkIf cfg.enable {
    programs.docker-cli = {
      enable = true;

      settings.proxies.default =
        lib.filterAttrs (_: value: value != null) {
          inherit (proxy) httpProxy httpsProxy noProxy;
        };
    };
  };
}