{ inputs, config, lib, pkgs, ... }:

{
    imports = [
        inputs.nixos-wsl.nixosModules.default
    ];

    wsl = {
        enable = true;
        defaultUser = "amadeus";
    };
    
    wsl.interop = {
	register = true;
	includePath = true;
    };

    rooting = {
        users.amadeus = {
            isSudoUser = true;
            shell = pkgs.zsh;

            git = {
                userName = "DankMozart";
                userEmail = "harmsamadeus@gmail.com";
            };
        };

        packages.utils.core.enable = true;
        packages.virtualisation.docker = {
            enable = true;
            users = [ "amadeus" ];
        };
    };

    services.openssh.enable = true;

    networking = {
        hostName = "wsl";

        proxy = {
            default = "http://proxy.brunata-muenchen.de:3128";
            noProxy = "brunata-muenchen.de,brunata-cloud.de,localhost,127.0.0.1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16";
        };
    };

    nix.settings.experimental-features = [
        "nix-command"
        "flakes"
    ];
    
    
    programs.zsh.enable = true;
    programs.nix-ld.enable = true;

    time.timeZone = "Europe/Berlin";
    i18n.defaultLocale = "en_US.UTF-8";

    system.stateVersion = "26.11";
}
