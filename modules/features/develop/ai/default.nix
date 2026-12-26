{ den, ... }:
{
  den.aspects.develop.ai = {
    includes = with den.aspects; [
      llm-agents
    ];
  };
}
