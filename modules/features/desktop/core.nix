{ den, ... }:
{
  den.aspects = {
    desktop.core = {
      includes = with den.aspects; [ oo7-keyring ];

      homeManager = { pkgs, ... }: {
        home.packages = with pkgs; [
          wl-clipboard # Clipboard support for tools
        ];
      };
    };

    oo7-keyring.nixos = { lib, ... }: {
      services.gnome.gnome-keyring.enable = lib.mkForce false; # Ensure gnome-keyring is disabled

      services.oo7.enable = true;
      security = {
        polkit.enable = true;
        pam.services = {
          login.oo7.enable = true;
          greetd.oo7.enable = true;
        };
      };
    };
  };
}
