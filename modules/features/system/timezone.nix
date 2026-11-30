# Automatic timezone

{ den, ... }:
{
  den.aspects.system.timezone = {
    includes = with den.aspects.system; [ geoclue ];

    nixos = { ... }: {
      services.automatic-timezoned.enable = true;
    };
  };
}
