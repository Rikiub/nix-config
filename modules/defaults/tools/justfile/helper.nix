# Helper to access flake justfile from anywhere

{
  den.default.homeManager =
    {
      pkgs,
      user,
      lib,
      config,
      ...
    }:
    let
      justfile = "${user.flakeDirectory}/justfile";
      flakeCmd = pkgs.writeShellApplication {
        name = "flake";
        runtimeInputs = with pkgs; [ just ];
        text = ''
          #!/usr/bin/env bash
          set -euo pipefail

          if [[ -f "${justfile}" ]]; then
            exec just -f "${justfile}" "$@"
          fi

          printf 'Error: no justfile found in: "${justfile}"' >&2
          exit 1
        '';
      };
    in
    {
      config = lib.mkMerge [
        {
          # Add helper command
          home.packages = [ flakeCmd ];
        }

        (lib.mkIf config.programs.carapace.enable {
          # Carapace completions
          xdg.configFile."carapace/specs/${flakeCmd.name}.yaml" =
            let
              flakeShow = "nix flake show --json ${user.flakeDirectory}";

              hosts = [
                "$(${flakeShow} | ${pkgs.jq}/bin/jq --raw-output '.nixosConfigurations | keys[]')"
              ];
              devShells = [
                "$(${flakeShow} | ${pkgs.jq}/bin/jq --raw-output '.devShells.[] | keys[]')"
              ];
            in
            {
              text = lib.generators.toYAML { } {
                inherit (flakeCmd) name;
                run = [
                  "just"
                  "--justfile"
                  "${justfile}"
                ];
                commands = [
                  {
                    name = "switch";
                    description = "Build and activate the new configuration";
                    completion.positional = [ hosts ];
                  }
                  {
                    name = "test";
                    description = "Build and activate the new configuration (until next reboot)";
                    completion.positional = [ hosts ];
                  }
                  {
                    name = "develop";
                    description = "Shell to a build environment";
                    completion.positional = [ devShells ];
                  }
                  {
                    name = "git";
                    description = "Run git on flake directory";
                    run = [ "git" ];
                  }
                  {
                    name = "open";
                    description = "Open configuration directory in application";
                    completion.positional = [ [ "$executables" ] ];
                  }
                ];
              };
            };
        })
      ];
    };
}
