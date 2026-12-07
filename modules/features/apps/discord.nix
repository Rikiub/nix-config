{
  den.aspects.discord.homeManager =
    { pkgs, ... }:
    {
      programs.discord.enable = true;

      # nixpkgs at the pinned rev doesn't tell Discord 1.0.170+ where the packaged
      # modules live, so startup fails with "Cannot find module
      # 'discord_desktop_core'". This is the upstream fix (nixpkgs#596428) applied
      # locally until nixos-unstable picks it up.
      programs.discord.package = pkgs.discord.override {
        unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
          nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.jq ];
          postInstall = (old.postInstall or "") + ''
            for app in $out/opt/*/; do
              jq --arg root "''${app}modules" \
                '. + { disableUpdater: true, localModulesRoot: $root }' \
                "$app/resources/build_info.json" > build_info.json
              install -m444 build_info.json "$app/resources/build_info.json"
            done
          '';
        });
      };
    };
}
