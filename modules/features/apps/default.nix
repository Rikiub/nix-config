{ den, ... }:
{
  den.aspects.apps = {
    includes = with den.aspects; [
      kde.apps
      firefox
      discord
      filelight
      ghostty
      obsidian
      sonora
      syncthing
    ];
  };
}
