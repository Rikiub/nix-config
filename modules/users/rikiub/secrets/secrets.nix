{
  den.aspects.rikiub.homeManager = { config, ... }: {
    sops = {
      defaultSopsFile = ./secrets.yaml;
      secrets."rikiub/env" = {
        format = "dotenv";
        key = "";
        sopsFile = ./secrets.env;
      };
    };

    systemd.user.services.flake.serviceConfig.EnvironmentFile = config.sops.secrets."rikiub/env".path;
  };
}
