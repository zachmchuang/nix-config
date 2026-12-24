{inputs, ...}: {
  imports = [inputs.zen-browser.homeModules.beta];

  programs.zen-browser = {
    enable = true;

    policies.ExtensionSettings = let
      amo = slug: {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
        installation_mode = "force_installed";
      };
    in {
      "uBlock0@raymondhill.net" = amo "ublock-origin";
      "{d634138d-c276-4fc8-924b-40a0ea21d284}" = amo "1password-x-password-manager";
      "addon@darkreader.org" = amo "darkreader";
      "sponsorBlocker@ajay.app" = amo "sponsorblock";
      "clipper@obsidian.md" = amo "web-clipper-obsidian";
    };

    # Reuse the existing Zen profile directory.
    profiles.default = {
      path = "hca8uurc.Default Profile";
      isDefault = true;

      search = {
        force = true;
        default = "google";
        engines = {
          # Built-in engines: only one extra alias each is supported.
          ddg.metaData.alias = "d";
          wikipedia.metaData.alias = "w";

          claude = {
            name = "Claude";
            urls = [{template = "https://claude.ai/new?q={searchTerms}";}];
            icon = "https://claude.ai/favicon.ico";
            definedAliases = ["c"];
          };
          reddit = {
            name = "Reddit";
            urls = [{template = "https://www.reddit.com/search/?q={searchTerms}";}];
            definedAliases = ["r"];
          };
          google-maps = {
            name = "Google Maps";
            urls = [{template = "https://www.google.com/maps/search/{searchTerms}";}];
            definedAliases = ["m"];
          };
          youtube = {
            name = "Youtube";
            urls = [{template = "https://www.youtube.com/results?search_query={searchTerms}";}];
            definedAliases = ["y"];
          };
        };
      };
    };
  };
}
