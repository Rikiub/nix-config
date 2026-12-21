{ den, ... }:
{
  den.aspects.apps = {
    includes = with den.aspects; [
      kde.apps
      discord
      filelight
      firefox
      ghostty
      obs-studio
      obsidian
      sonora
      syncthing
    ];
  };
}
