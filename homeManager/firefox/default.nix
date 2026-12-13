{ inputs, pkgs, config, ...}: {
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    profiles = {
      default = {
        id = 0;
        name = "lkmqdoge";
        isDefault = true;
        settings = {
          "browser.shell.checkDefaultBrowser" = false;
          "browser.shell.defaultBrowserCheckCount" = 1;

          "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
          "browser.newtabpage.activity-stream.improvesearch.handoffToAwesomebar" = false;

          "browser.search.suggest.enabled" = false;
          "browser.search.suggest.enabled.private" = false;

          "browser.urlbar.suggest.searches" = false;
          "browser.urlbar.showSearchSuggestionsFirst" = false;

          "browser.sessionstore.enabled" = true;
          "browser.sessionstore.resume_from_crash" = true;
          "browser.sessionstore.resume_session_once" = true;

          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "browser.tabs.drawInTitlebar" = true;
          "svg.context-properties.content.enabled" = true;
          "general.smoothScroll" = true;
          "uc.tweak.hide-tabs-bar" = true;
          "uc.tweak.hide-forward-button" = true;
          "uc.tweak.rounded-corners" = true;
          "uc.tweak.floating-tabs" = true;
          "layout.css.color-mix.enabled" = true;
          "layout.css.light-dark.enabled" = true;
          "layout.css.has-selector.enabled" = true;
          "media.ffmpeg.vaapi.enabled" = true;
          "media.rdd-vpx.enabled" = true;

          "browser.tabs.tabmanager.enabled" = false;

          "full-screen-api.ignore-widgets" = false;
          "browser.urlbar.suggest.engines" = true;
          "browser.urlbar.suggest.openpage" = false;
          "browser.urlbar.suggest.bookmark" = false;
          "browser.urlbar.suggest.addons" = false;
          "browser.urlbar.suggest.pocket" = false;
          "browser.urlbar.suggest.topsites" = false;
          "browser.toolbars.bookmarks.visibility" = "never";

          # nova
          "browser.aboutaddons.novaThemesPickerEnabled" = false;
          "browser.newtabpage.activity-stream.nova.enabled" = false;
          "browser.nova.enabled" = false;
          "pdfjs.enableNova" = false;
        };

        search = {
          force = true;
          default = "Startpage";
          engines = {
            "Startpage" = {
              urls = [{ template = "https://www.startpage.com/rvd/search?query={searchTerms}&language=auto"; }];
              icon = "https://www.startpage.com/sp/cdn/favicons/mobile/android-icon-192x192.png";
              updateInterval = 24 * 60 * 60 * 1000; # every day
              definedAliases = [ "@s" ];
            };
          };
        };

        extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
          ublock-origin 
        ];
        userChrome = ./userChrome.css;
      };
    };
  };
}
