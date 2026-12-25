{ den, ... }:
{
  den.aspects.develop.tools = {
    includes = with den.aspects; [
      # Language
      # kdl
      lsp
      nix
      nodejs
      python

      # VCS
      git

      # Tools
      direnv
      just
    ];
  };
}
