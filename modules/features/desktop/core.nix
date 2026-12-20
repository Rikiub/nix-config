{ den, ... }:
{
  den.aspects.desktop.core = {
    includes = with den.aspects; [ oo7-keyring ];

    homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        wl-clipboard # Clipboard support for tools
      ];
    };
  };
}
