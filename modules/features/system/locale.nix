# Internationalisation properties

{
  den.aspects.system.locale.nixos = { ... }: {
    i18n = {
      defaultLocale = "es_VE.UTF-8";

      extraLocales = "all"; # Include all locales
      extraLocaleSettings.LC_COLLATE = "C"; # Use standard sorting
    };
  };
}
