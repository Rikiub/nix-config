# Location with GeoClue

{
  den.aspects.system.location.nixos = { config, lib, ... }: {
    config = lib.mkMerge [
      {
        location.provider = "geoclue2";
      }

      (lib.mkIf config.networking.wireless.iwd.enable {
        services.geoclue2 = {
          # Disable location from WiFi devices.
          # Because GeoClue don't supports iwd backend.
          # So IP geolocation is accurate enough.
          enableWifi = false;
          enable3G = false;
          enableCDMA = false;
          enableModemGPS = false;
          enableNmea = false;
        };

        # Since GeoClue 2.8, the IP source is disabled unless a method is configured.
        # conf.d files replace the main configuration, so write the full config plus [ip].
        environment.etc."geoclue/conf.d/99-ip.conf".text = ''
          ${config.environment.etc."geoclue/geoclue.conf".text}
          [ip]
          enable=true
          method=ichnaea
          url=${config.services.geoclue2.geoProviderUrl}
        '';

        systemd.services.geoclue.restartTriggers = [
          config.environment.etc."geoclue/conf.d/99-ip.conf".source
        ];
      })
    ];
  };
}
