{ den, ... }:
{
  den.aspects.system = {
    includes = with den.aspects.system; [
      # Core
      bootloader
      kernel

      keymap
      timezone
      locale

      misc
      vm

      # Programs
      fuse
      nix-ld
      ssh
      sudo
    ];
  };
}
