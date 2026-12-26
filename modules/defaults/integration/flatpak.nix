# Any aspect can declare flatpak packages

{ inputs, ... }:
{
  flake-file.inputs = {
    nix-flatpak.url = "github:gmodena/nix-flatpak";
  };

  den.default = {
    nixos = { host, ... }: {
      imports = [
        inputs.nix-flatpak.nixosModules.nix-flatpak
      ];
      services.flatpak.enable = if host.wsl.enable then false else true; # Disabled on WSL
    };

    homeManager = { ... }: {
      imports = [
        inputs.nix-flatpak.homeManagerModules.nix-flatpak
      ];
    };
  };
}
