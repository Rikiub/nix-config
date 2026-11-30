# Automatic timezone

{
  den.aspects.system.timezone.nixos = { ... }: {
    time.timeZone = null;

    # Enable location
    location.provider = "geoclue2";
    services.geoclue2 = {
      enable = true;
      geoProviderUrl = "https://api.beacondb.net/v1/geolocate";
    };

    services.automatic-timezoned.enable = true;
  };
}
