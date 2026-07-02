{ pkgs, pkgs-unstable, ... }:

{
  programs.firefox = {
    enable = true;
    package = pkgs-unstable.firefox;
    # https://mozilla.github.io/policy-templates/
    policies = {
      SearchEngines = {
        Default = "DuckDuckGo";
      };
      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
        FirefoxLabs = false;
      };
      FirefoxHome = {
        Search = true;
        TopSites = false;
        SponsoredTopSites = false;
        Highlights = false;
        Pocket = false;
        Stories = false;
        SponsoredPocket = false;
        SponsoredStories = false;
        Snippets = false;
        Locked = true;
      };
      AIControls = {
        Default = {
          Value = "blocked";
          Locked = true;
        };
      };
      SearchSuggestEnabled = false;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Category = "strict";
        BaselineExceptions = true;
        ConvenienceExceptions = false;
      };
      OfferToSaveLoginsDefault = false;
      PasswordManagerEnabled = false;
      SanitizeOnShutdown = {
        Cache = true;
        FormData = true;
        Locked = true;
      };
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DNSOverHTTPS = {
        Enabled = true;
        Fallback = true;
      };
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        };
        "jid1-MnnxcxisBPnSXQ@jetpack" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi";
        };
        "jid1-ZAdIEUB7XOzOJw@jetpack" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/duckduckgo-for-firefox/latest.xpi";
        };
        "jid1-q4sG8pYhq8KGHs@jetpack" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/adblock-for-youtube/latest.xpi";
        };
        "{f8793186-e9da-4332-aa1e-dc3d9f7bb04c}" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/hackertab-dev/latest.xpi";
        };
        "idcac-pub@guus.ninja" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/istilldontcareaboutcookies/latest.xpi";
        };
        "nordvpnproxy@nordvpn.com" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/nordvpn-proxy-extension/latest.xpi";
        };
        "78272b6fa58f4a1abaac99321d503a20@proton.me" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/proton-pass/latest.xpi";
        };
        "vpn@proton.ch" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/proton-vpn-firefox-extension/latest.xpi";
        };
        "firefoxpwa@filips.si" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/pwas-for-firefox/latest.xpi";
        };
        "{44459e6c-11be-47a6-9c6c-8db603d9105d}" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/tokyo-night-storm-dark-theme/latest.xpi";
        };
      };
    };
    preferences = {
      "privacy.globalprivacycontrol.enabled" = true;
      "browser.crashReports.unsubmittedCheck.autoSubmit2" = false;
      "browser.tabs.crashReporting.sendReport" = false;
      "app.normandy.enabled" = false;
      "sidebar.revamp" = true;
      "sidebar.verticalTabs" = true;
      "sidebar.position_start" = false;
      "sidebar.expandOnHover" = false;
      "sidebar.visibility" = "always-show";
      "sidebar.main.tools" = "history,bookmarks";
    };

    nativeMessagingHosts.packages = [ pkgs-unstable.firefoxpwa ];
  };
  environment.systemPackages = [
    pkgs-unstable.firefoxpwa
  ];
}
