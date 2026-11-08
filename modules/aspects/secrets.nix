{
  flake.aspects.secrets = {
    nixos =
      {
        inputs,
        pkgs,
        config,
        ...
      }:
      {
        imports = [ inputs.sops-nix.nixosModules.sops ];

        sops = {
          defaultSopsFile = ../../secrets/shared.yaml;
          age = {
            sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
            keyFile = "/var/lib/sops/age/keys.txt";
            generateKey = true;
          };
        };
        environment.systemPackages = with pkgs; [ sops ];
      };

    homeManager = { inputs, config, ... }: {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      sops = {
        age = {
          keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
        };
      };
    };
  };
}
