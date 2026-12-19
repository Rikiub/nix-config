{ den, ... }:
{
  flake-file.inputs = {
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  den.aspects.llm-agents = {
    includes = with den.aspects; [
      opencode
      pi-agent
    ];

    homeManager = { inputs', ... }: {
      home.packages = with inputs'.llm-agents.packages; [
        freebuff
      ];

      programs.git.ignores = [ ".freebuff/" ];
    };
  };
}
