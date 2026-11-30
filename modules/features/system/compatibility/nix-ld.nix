# Improve compatibility with external binaries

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
