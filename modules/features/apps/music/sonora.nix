# Music Player

{ inputs, ... }:
{
  flake-file.inputs = {
    sonora = {
      url = "github:sonorahq/sonora/stable";
      inputs.nixpkgs.autoFollow = false;
    };
  };

  den.aspects.sonora = {
    homeManager = { ... }: {
      imports = [ inputs.sonora.homeModules.default ];

      programs.sonora = {
        enable = true;
        settings = {
          appearance.theme = "system";
          playback.gapless = true;

          general = {
            provider = "youtube";
            startup = "songs";
            adaptive_menu = true;
          };
          discord = {
            presence = true;
            show_album = false;
          };

          panels = {
            library = [
              "songs"
              "albums"
              "artists"
              "playlists"
            ];
            player = [
              "comments"
              "lyrics"
              "queue"
            ];
            sidebar = [
              "home"
              "search"
              "history"
            ];
          };
        };
      };
    };

    nixos = { ... }: {
      nix.settings = {
        extra-substituters = [ "https://sonora.cachix.org" ];
        extra-trusted-public-keys = [ "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q=" ];
      };
    };
  };
}
