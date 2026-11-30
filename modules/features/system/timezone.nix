# Automatic timezone

{ den, ... }:
{
  den.aspects.system = {
    timezone = {
      includes = with den.aspects.system; [ geoclue ];

      nixos = { ... }: {
        # Automatic timezone
        services.automatic-timezoned.enable = true;
      };
    };

    geoclue.nixos =
      { config, ... }:
      let
        geoclueConf = "geoclue/conf.d/99-ip.conf";
      in
      {
        # Set geoclue to find current location
        location.provider = "geoclue2";

        services.geoclue2 = {
          # Disable determinate location from WiFi devices.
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
        environment.etc.${geoclueConf}.text = ''
          ${config.environment.etc."geoclue/geoclue.conf".text}
          [ip]
          enable=true
          method=ichnaea
          url=${config.services.geoclue2.geoProviderUrl}
        '';

        systemd.services.geoclue.restartTriggers = [
          config.environment.etc.${geoclueConf}.source
        ];
      };
  };
}
