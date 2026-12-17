{
  den.aspects.pi-agent.homeManager = { pkgs, ... }: {
    programs.pi-coding-agent = {
      enable = true;
      extraPackages = with pkgs; [ pi-acp ];
    };
  };
}
