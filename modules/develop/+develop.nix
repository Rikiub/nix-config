{ den, ... }:
{
  den.aspects.develop = {
    includes = with den.aspects; [
      # AI
      opencode
      llm-agents

      # Editor
      zed-editor # GUI
      fresh-editor # TUI

      # Language
      # kdl
      lsp
      nix
      nodejs
      python

      # Tools
      direnv
      git
      just
    ];
  };
}
