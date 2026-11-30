{ den, ... }:
{
  den.aspects.system = {
    includes = with den.aspects.system; [
      # Core
      bootloader
      compatibility
      region

      # Others
      branding
      kernel
      location
      ssh
      sudo
      vm
    ];
  };
}
