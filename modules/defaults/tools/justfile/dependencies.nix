# Justfile dependencies

{
  den.default.homeManager =
    {
      home ? null,
      user,
      pkgs,
      ...
    }:
    {
      home.packages = with pkgs; [
        just
        sops
        git
      ];

      programs.topgrade = {
        enable = true;
        settings = {
          misc = {
            # A standalone Home Manager manages itself, while a Home Manager
            # nested in a NixOS host is updated by the system rebuild.
            disable = if home != null then [ "nix" ] else [ "home_manager" ];
            pre_sudo = true;
          };
        };
      };

      programs.nh = {
        enable = true;
        flake = user.flakeDirectory;
      };
    };
}
