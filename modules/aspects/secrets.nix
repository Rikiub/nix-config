{
  flake.aspects.secrets =
    let
      defaultSopsFile = ../../secrets/shared.yaml;
    in
    {
      nixos = { inputs, pkgs, ... }: {
        imports = [ inputs.sops-nix.nixosModules.sops ];

        sops = {
          inherit defaultSopsFile;
          age = {
            sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
          };
        };
        environment.systemPackages = with pkgs; [ sops ];
      };

      homeManager = { inputs, config, ... }: {
        imports = [ inputs.sops-nix.homeManagerModules.sops ];

        sops = {
          inherit defaultSopsFile;
          age = {
            sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
            keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
          };
        };
      };
    };
}
