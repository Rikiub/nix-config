{
  den.aspects.zed-editor.homeManager = { ... }: {
    programs.zed-editor = {
      enable = true;

      mutableUserSettings = true;
      userSettings = {
        format_on_save = "on";
        project_panel.dock = "left";
        theme = {
          mode = "system";
          light = "Catppuccin Latte";
          dark = "Catppuccin Frappé";
        };
      };

      extensions = [
        # Themes
        "catppuccin"
      ];
    };
  };
}
