{ den, ... }:
{
  den.aspects.editor = {
    includes = with den.aspects; [
      fresh-editor
      zed-editor
    ];

    homeManager = { ... }: {
      programs.zed-editor.defaultEditor = true;
    };
  };
}
