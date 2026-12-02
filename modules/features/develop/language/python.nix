{ den, ... }:
{
  den.aspects.python = {
    includes = with den.aspects.python; [ _ ];

    tools.homeManager = { ... }: {
      programs.uv.enable = true; # Python Toolchain
    };

    editor.homeManager =
      { pkgs, ... }:
      let
        packages = with pkgs; [
          ty
          ruff
        ];
      in
      {
        # Editor Integration
        programs = {
          zed-editor = {
            extraPackages = packages;
            extensions = [ "python" ];

            userSettings = {
              languages.Python.language_servers = [
                "ty"
                "!basedpyright"
                "!pyrefly"
                "..."
              ];
            };
          };

          fresh-editor = {
            extraPackages = packages;

            settings = {
              lsp.python = [
                {
                  enabled = true;
                  auto_start = true;
                  command = "ty";
                  args = [ "server" ];
                }
                {
                  enabled = true;
                  auto_start = true;
                  command = "ruff";
                  args = [ "server" ];
                }
              ];
            };
          };
        };
      };
  };
}
