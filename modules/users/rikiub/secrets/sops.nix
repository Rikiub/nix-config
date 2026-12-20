{
  den.aspects.rikiub.homeManager =
    { config, pkgs, ... }:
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

      # Write env file to \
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
