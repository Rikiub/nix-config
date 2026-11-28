{
  den.aspects.rosetta.homeManager = { ... }: {
    wayland.windowManager.niri.extraConfig = ''
      output "eDP-1" {
        scale 1.25
      }
    '';
  };
}
