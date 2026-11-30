# Improve compability with apps

{
  den.aspects.system.nix-ld.nixos = { pkgs, ... }: {
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        glib
      ];
    };
  };
}
