{
  den.aspects.rikiub.homeManager =
    { config, ... }:
    let
      secretName = "rikiub-env";
    in
    {
      sops = {
        defaultSopsFile = ./secrets.yaml;
        secrets.${secretName} = {
          format = "dotenv";
          key = "";
          sopsFile = ./secrets.env;
        };
      };

      systemd.user.services.${secretName}.serviceConfig.EnvironmentFile =
        config.sops.secrets.${secretName}.path;
    };
}
