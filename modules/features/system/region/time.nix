# Automatic timezone

{ den, ... }:
{
  den.aspects.system.time = {
    includes = with den.aspects.system; [ location ];

    nixos = { ... }: {
      services.automatic-timezoned.enable = true;
    };
  };
}
