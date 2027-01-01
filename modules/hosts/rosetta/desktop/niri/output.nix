{
  den.aspects.rosetta.homeManager = { ... }: {
    wayland.windowManager.niri.settings = {
      output = {
        _args = [ "eDP-1" ];
        scale = 1.25;
        variable-refresh-rate._props.on-demand = true;
      };
    };
  };
}
