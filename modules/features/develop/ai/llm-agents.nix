{ inputs, den, ... }:
{
  flake-file.inputs = {
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  den.aspects.llm-agents = {
    includes = with den.aspects; [
      opencode
      pi-agent
    ];

    homeManager = { pkgs, ... }: {
      home.packages = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
        freebuff
      ];

      programs.git.ignores = [ ".freebuff/" ];
    };
  };
}
