{ den, ... }:
{
  den.aspects.terminal = {
    includes = with den.aspects; [
      nushell
      bat
      cli
      clipboard
    ];
  };
}
