{ ... }:

{
    home.stateVersion = "26.05";

    rooting.zsh.enable = true;

    programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
    };
}
