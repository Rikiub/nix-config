{
  den.aspects.kdl.homeManager =
    { pkgs, ... }:
    let
      packages = with pkgs; [ kdlfmt ];
    in
    {
      # Editor Integration
      programs = {
        zed-editor = {
          extraPackages = packages;
          extensions = [ "kdl" ];

          userSettings = {
            languages.Kdl.formatter.external = {
              command = "kdlfmt";
              arguments = [
                "format"
                "-"
              ];
            };
          };
        };

        fresh-editor = {
          extraPackages = packages;

          settings = {
            languages.kdl.formatter = {
              command = "kdlfmt";
              args = [
                "format"
                "-"
              ];
            };
          };
        };
      };
    };
}
