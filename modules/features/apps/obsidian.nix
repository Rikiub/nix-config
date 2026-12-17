{ den, ... }:
{
  den.aspects.obsidian = {
    includes = with den.aspects.obsidian; [ _ ];

    app.homeManager = { ... }: {
      programs.obsidian = {
        enable = true;
        cli.enable = true;
      };

      xdg.mimeApps.defaultApplications = {
        "text/markdown" = "md.obsidian.Obsidian.desktop";
      };
    };

    tools.homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        defuddle
      ];
    };

    skills.homeManager = { pkgs, ... }: {
      programs.opencode.skills = {
        obsidian = pkgs.fetchFromGitHub {
          owner = "obsidianmd";
          repo = "obsidian-skills";
          rev = "43d0e1faa2c671b07264cfd5e2406d6f5745eba5"; # tag: 1.2.4
          hash = "sha256-Xk2U/52txz+Yei9IW0Uv24PmZIDKpasWYjt/bURRzKs=";
        };
      };
    };
  };
}
