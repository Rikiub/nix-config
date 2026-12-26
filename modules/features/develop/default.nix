{ den, ... }:
{
  den.aspects.develop = {
    includes = with den.aspects; [
      develop.ai
      develop.editor
      develop.tools
    ];
  };
}
