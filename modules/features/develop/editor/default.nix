{ den, ... }:
{
  den.aspects.develop.editor = {
    includes = with den.aspects; [
      fresh-editor
      zed-editor
    ];

    homeManager = { ... }: {
      programs.zed-editor.defaultEditor = true;
    };
  };
}
