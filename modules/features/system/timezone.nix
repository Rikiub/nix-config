# Automatic timezone

{
  den.aspects.system.timezone.nixos = { config, ... }: {
    # Use GeoClue to find the current location.
    location.provider = "geoclue2";
    services.automatic-timezoned.enable = true;

    # NixOS does not expose GeoClue's [ip] section, and since GeoClue 2.8 the
    # IP source is disabled unless a method is configured. conf.d files
    # replace the main configuration, so write the full config plus [ip].
    environment.etc."geoclue/conf.d/99-ip.conf".text = ''
      ${config.environment.etc."geoclue/geoclue.conf".text}
      [ip]
      enable=true
      method=ichnaea
      url=${config.services.geoclue2.geoProviderUrl}
    '';

    systemd.services = {
      geoclue.restartTriggers = [
        config.environment.etc."geoclue/conf.d/99-ip.conf".source
      ];
      automatic-timezoned.restartTriggers = [
        config.environment.etc."geoclue/conf.d/99-ip.conf".source
      ];
    };
  };
}
