{
  flake-file.inputs = {
    sops-nix.url = "github:Mic92/sops-nix";
  };

  flake.default.homeManager =
    {
      inputs,
      pkgs,
      user,
      ...
    }:
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      sops = {
        defaultSopsFile = "${user.flakeDirectory}/secrets/shared.yaml";
        age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
      };

      environment.systemPackages = with pkgs; [ sops ];
    };
}
