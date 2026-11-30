# Compability wrapper for fuse2
# Neccesary for mount in restic and others

{
  den.aspects.system.fuse.nixos = { lib, pkgs, ... }: {
    security.wrappers.fusermount = {
      setuid = true;
      owner = "root";
      group = "root";
      source = "${lib.getBin pkgs.fuse3}/bin/fusermount3";
    };
  };
}
