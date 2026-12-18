#

{ inputs, ... }:
{
  flake-file.inputs = {
    sonora.url = "github:sonorahq/sonora/stable";
  };

  den.aspects.sonara = {
    nixos = { ... }: {
      nix.settings = {
        extra-substituters = [ "https://sonora.cachix.org" ];
        extra-trusted-public-keys = [ "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q=" ];
      };
    };

    homeManager = { ... }: {
      imports = [ inputs.sonora.homeModules.default ];

      programs.sonora = {
        enable = true;
        settings = {
          general.provider = "youtube";
          playback.gapless = true;
          appearance.theme = "system";
        };
      };
    };
  };
}
