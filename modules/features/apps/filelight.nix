# Disk Usage

{
  den.aspects.filelight.homeManager = { pkgs, ... }: {
    home.packages = with pkgs.kdePackages; [ filelight ];
  };
}
