{
  den.aspects.rikiub.homeManager =
    { config, pkgs, ... }:
    let
      fileName = "secrets";
      secretName = "rikiub-env";
    in
    {
      sops = {
        defaultSopsFile = ./${fileName}.yaml;
        secrets.${secretName} = {
          sopsFile = ./${fileName}.env;
          format = "dotenv";
          key = "";
        };
      };

      # Load .env file
      systemd.user.services.load-sops-env = {
        Install.WantedBy = [ "default.target" ];
        Service = {
          Type = "oneshot";
          RemainAfterExit = true;
          ExecStart = "${pkgs.writeShellScript "load-sops-env" ''
            if [ -f "${config.sops.secrets.${secretName}.path}" ]; then
              while IFS='=' read -r key value; do
                [[ -z "$key" || "$key" =~ ^# ]] && continue
                value="''${value%\"}"
                value="''${value#\"}"
                value="''${value%\'}"
                value="''${value#\'}"
                systemctl --user set-environment "$key=$value"
              done < "${config.sops.secrets.${secretName}.path}"
            fi
          ''}";
        };
      };
    };
}
