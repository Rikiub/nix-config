{
  den.aspects.rosetta.nixos = { host, ... }: {
    fileSystems = {
      # Data Partition
      ${host.dataDrive.mount} = {
        device = "/dev/disk/by-uuid/DC640DFC640DD9E2";
        fsType = "ntfs";
        options = [
          "defaults"
          "noatime"
          "nofail"
          "windows_names"
        ];
      };
    };
  };
}
