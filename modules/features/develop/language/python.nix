{ den, ... }:
{
  den.aspects.python = {
    includes = with den.aspects.python; [ _ ];

    tools.homeManager = { ... }: {
      programs.uv.enable = true; # Python Toolchain
    };

    editor.homeManager = { pkgs, ... }: {
      # Editor Integration
      programs = {
        zed-editor = {
          extraPackages = with pkgs; [ ty ];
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
          extraPackages = with pkgs; [ ty ];

          settings = {
            lsp.python = [
              {
                enabled = true;
                auto_start = true;
                command = "ty";
                args = [ "server" ];
              }
            ];
          };
        };
      };
    };
  };
}
