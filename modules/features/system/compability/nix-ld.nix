{
  den.aspects.system.nix-ld.nixos = { pkgs, ... }: {
    # Improve compability with apps
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        glib
      ];
    };
  };
}
