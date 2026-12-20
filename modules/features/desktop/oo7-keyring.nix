{
  den.aspects.oo7-keyring.nixos = { lib, ... }: {
    services.gnome.gnome-keyring.enable = lib.mkForce false; # Ensure gnome-keyring is off

    services.oo7.enable = true;
    security = {
      polkit.enable = true;
      pam.services = {
        login.oo7.enable = true;
        greetd.oo7.enable = true;
      };
    };
  };
}
