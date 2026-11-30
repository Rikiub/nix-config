# Automatic timezone

{
  den.aspects.system.timezone.nixos = { config, ... }: {
    # automatic-timezoned sets the timezone imperatively through timedated.
    time.timeZone = null;

    # Use GeoClue to find the current location.
    location.provider = "geoclue2";

    services.geoclue2 = {
      # GeoClue's WiFi source only talks to wpa_supplicant, but this system
      # uses iwd. IP geolocation is accurate enough to determine the timezone.
      enableWifi = false;
      enable3G = false;
      enableCDMA = false;
      enableModemGPS = false;
      enableNmea = false;
    };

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
