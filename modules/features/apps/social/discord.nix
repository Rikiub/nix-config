{
  den.aspects.discord.homeManager = { pkgs, ... }: {
    programs.discord.enable = true;

    # Autostart
    xdg.configFile."autostart/discord-minimized.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Discord
      Exec=${pkgs.discord}/bin/discord --start-minimized
      Icon=discord
      StartupWMClass=discord
    '';
  };
}
