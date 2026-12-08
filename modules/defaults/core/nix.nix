# Nix Configuration

{
  den.default.nixos = { ... }: {
    nix.settings = {
      # Remove warning because is verbose
      warn-dirty = false;

      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
}
