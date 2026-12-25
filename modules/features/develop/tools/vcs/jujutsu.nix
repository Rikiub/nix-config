{
  den.aspects.jujutsu.homeManager = { pkgs, ... }: {
    # Jujutsu
    programs.jujutsu.enable = true;

    # Tools
    home.packages = with pkgs; [ lazyjj ];
  };
}
