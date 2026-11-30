{ den, ... }:
{
  den.aspects.system.region = {
    includes = with den.aspects.system; [
      keymap
      locale
      time
    ];
  };
}
