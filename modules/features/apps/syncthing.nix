{
  den.aspects.syncthing.homeManager =
    { pkgs, ... }:
    let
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
      # Daemon / Tray
      services.syncthing = {
        enable = true;
        tray = {
          enable = true;
          package = pkgs'.syncthingtray;
        };
      };
    };
}
