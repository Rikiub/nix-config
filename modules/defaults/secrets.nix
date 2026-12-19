{ inputs, ... }:
{
  flake-file.inputs = {
    sops-nix.url = "github:Mic92/sops-nix";
  };

  den.default.homeManager =
    {
      pkgs,
      user,
      config,
      ...
    }:
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      sops = {
        defaultSopsFile = "${user.flakeDirectory}/secrets/shared.yaml";
        age = {
          sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
          keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
        };
      };

      home.packages = with pkgs; [ sops ];
    };
}
