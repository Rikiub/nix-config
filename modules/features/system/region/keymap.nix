{
  den.aspects.system.keymap.nixos = { ... }: {
    # Keymap
    services.xserver.xkb = {
      layout = "us";
      variant = "altgr-intl";
    };

    # Console Keymap
    console.keyMap = "us";
  };
}
