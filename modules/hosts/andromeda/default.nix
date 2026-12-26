{ den, ... }:
{
  den.aspects.andromeda = {
    includes = with den.aspects; [
      terminal
      develop.tools
    ];
  };

  den.hosts.x86_64-linux.andromeda = {
    wsl.enable = true;
    users.rikiub = { };
  };
}
