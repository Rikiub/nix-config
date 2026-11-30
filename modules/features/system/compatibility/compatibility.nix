{ den, ... }:
{
  den.aspects.system.compatibility = {
    includes = with den.aspects.system; [
      fuse
      nix-ld
    ];
  };
}
