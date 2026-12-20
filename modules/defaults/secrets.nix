{ inputs, ... }:
{
  flake-file.inputs = {
    sops-nix.url = "github:Mic92/sops-nix";
  };

  den.aspects.rikiub.homeManager = { pkgs, config, ... }: {
    imports = [ inputs.sops-nix.homeManagerModules.sops ];

    sops = {
      age = {
        sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
        keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
      };
    };

    home.packages = with pkgs; [ sops ];
  };
}
