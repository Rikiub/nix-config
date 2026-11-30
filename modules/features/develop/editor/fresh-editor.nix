{
  den.aspects.fresh-editor.homeManager = { ... }: {
    programs.fresh-editor = {
      enable = true;

      mutableSettings = true;
      settings = {
        theme = "dracula";
      };
    };
  };
}
