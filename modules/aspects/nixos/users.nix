{
  flake.aspects.users.nixos = { user, config, ... }: {
    sops.secrets."user/rikiub" = { };

    users.users.${user.name} = {
      isNormalUser = true;
      description = user.label;
      hashedPasswordFile = config.sops.secrets."user/rikiub".path;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
