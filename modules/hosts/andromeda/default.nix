{ den, ... }:
{
  den.aspects.andromeda = {
    includes = with den.aspects; [ 
      terminal

      # Dev
      develop.tools
    ];
  };

  den.hosts.x86_64-linux.andromeda = {
    wsl.enable = true;
    users.rikiub = { };
  };
}
