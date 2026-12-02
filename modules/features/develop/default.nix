{ den, ... }:
{
  den.aspects.develop = {
    includes = with den.aspects; [
      # AI
      llm-agents

      # Editors
      editor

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
