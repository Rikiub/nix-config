{ den, ... }:
{
  den.aspects.apps = {
    includes = with den.aspects; [
      kde.apps
      discord
      firefox
      ghostty
      obsidian
      sonara
      syncthing
    ];
  };
}
