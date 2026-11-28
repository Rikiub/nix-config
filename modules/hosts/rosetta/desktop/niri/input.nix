{
  den.aspects.rosetta.homeManager = { ... }: {
    wayland.windowManager.niri.extraConfig = ''
      input {
        mouse {
          accel-speed 0.1
        }
      }
    '';
  };
}
