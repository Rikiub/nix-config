{
  den.aspects.rosetta.homeManager =
    {
      host,
      config,
      pkgs,
      ...
    }:
    let
      ## Configuration

      dataHome = host.dataDrive.home;

      dev = {
        phone = "Android";
      };
      devices = [
        dev.phone
      ];
      ignorePerms = true;

      ## Overrides

      # The patch hash in nixpkgs no longer matches the normalized patch
      # that GitHub serves. Override it in the whole Qt package set so all
      # packages (qtutilities, qtforkawesome, syncthingtray) use the fixed one.
      fixedQtutilities = _final: prev: {
        qt6Packages = prev.qt6Packages.overrideScope (
          _qfinal: qprev: {
            qtutilities = qprev.qtutilities.overrideAttrs (_: {
              patches = [
                (prev.fetchpatch {
                  name = "fix-quick-controls-style-module-name.patch";
                  url = "https://github.com/Martchus/qtutilities/commit/4ab34adf6d8ab95cce2c49bf4ee3478eb9981fae.diff";
                  hash = "sha256-Sk1ecwlQ69jtEO1rU3oUD9qK2YQ/rPCKzpUg7iROrsk=";
                })
              ];
            });
          }
        );
      };
      pkgs' = pkgs.extend fixedQtutilities;
    in
    {
      home.packages = with pkgs'; [ syncthingtray ];

      services.syncthing = {
        enable = true;

        settings = {
          devices = {
            ${dev.phone} = {
              id = "F7E4ZZI-OIBBWZ6-KHSYACL-SRO66AJ-AWRMLNI-E3BDF3Q-BKTAMPG-U25LGAT";
            };
          };
          folders = {
            "Publico" = {
              id = "publico";
              path = "${config.xdg.userDirs.publicShare}";
              inherit devices ignorePerms;
            };
            "Obsidian" = {
              id = "obsidian";
              path = "${dataHome}/Documentos/Obsidian";
              inherit devices ignorePerms;
            };
            "Musica" = {
              id = "musica";
              path = "${dataHome}/Musica/Personal";
              inherit devices ignorePerms;
            };
            "Imagenes" = {
              id = "imagenes";
              path = "${dataHome}/Imagenes/Personal";
              inherit devices ignorePerms;
            };
            "Videos" = {
              id = "videos";
              path = "${dataHome}/Videos/Personal";
              inherit devices ignorePerms;
            };
          };
        };
      };
    };
}
