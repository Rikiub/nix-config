{ inputs, ... }:
{
  flake-file.inputs = {
    sops-nix.url = "github:Mic92/sops-nix";
  };

  den.default.homeManager =
    { pkgs, config, ... }:
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];
      home.packages = with pkgs; [ sops ];

      sops = {
        defaultSopsFile = ../../secrets/shared.yaml;
        defaultSopsFormat = "yaml";

        age = {
          sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
          keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
        };
      };

      sops.secrets."env" = {
        format = "dotenv";
        key = "";
        sopsFile = ../../secrets/shared.env;
      };
      systemd.user.services.flake.serviceConfig.EnvironmentFile = config.sops.secrets."env".path;
    };
}
