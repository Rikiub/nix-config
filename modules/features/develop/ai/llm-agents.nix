{ inputs, ... }:
{
  flake-file.inputs = {
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  den.aspects.llm-agents.homeManager = { pkgs, ... }: {
    home.packages = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
      freebuff
    ];

    programs.git.ignores = [ ".freebuff/" ];
  };
}
