{ inputs, ... }:
{
  flake-file.inputs = {
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
  };

  den.aspects.zen-browser.homeManager = { ... }: {
    imports = [ inputs.zen-browser.homeModules.twilight ];

    programs.zen-browser = {
      enable = true;

      policies = {
        ExtensionSettings = {
          "uBlock0@raymondhill.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          };
        };

        SearchEngines = {
          Default = "Brave Search";
          Remove = [
            "Bing"
            "DuckDuckGo"
            "Perplexity"
            "Wikipedia (es)"
            "eBay"
          ];
        };
      };

      profiles.default = {
        search.engines = {
          "Brave Search" = {
            urls = [ { template = "https://search.brave.com/search?q={searchTerms}"; } ];
            icon = "https://cdn.search.brave.com/serp/v3/_app/immutable/assets/favicon-96x96.whEolsYu.png";
            definedAliases = [ "@brave" ];
          };
        };

        settings = {
          "browser.toolbars.bookmarks.visibility" = "never"; # Remove bookmarks
          "browser.tabs.inTitlebar" = 0; # Remove CSD
          "browser.taskbarTabs.enabled" = true; # PWAs
        };
      };
    };
  };
}
