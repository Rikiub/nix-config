{ inputs, ... }:
{
  flake-file.inputs = {
    determinate = {
      url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
      inputs = {
        nixpkgs.autoFollow = false;
        nix.inputs.nixpkgs.autoFollow = false;
      };
    };
  };

  den.default.nixos = { ... }: {
    nix.settings = {
      extra-substituters = [ "https://install.determinate.systems" ];
      extra-trusted-public-keys = [ "cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM=" ];
    };

    imports = [ inputs.determinate.nixosModules.default ];
  };
}
