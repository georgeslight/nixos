{ config, pkgs, ... }:

let
  # Theme colors from Stylix. Change the scheme in stylix.nix and
  # everything here follows.
  c = config.lib.stylix.colors.withHashtag;
  rgb = config.lib.stylix.colors;
  mkRgba = base: alpha: "rgba(${rgb."${base}-rgb-r"}, ${rgb."${base}-rgb-g"}, ${rgb."${base}-rgb-b"}, ${alpha})";
in
{
  # We theme swaync's CSS manually below (from Stylix) instead of using the
  # stylix swaync target, which would override this custom layout.
  stylix.targets.swaync.enable = false;

  services.swaync = {
    enable = true;
    package = pkgs.swaynotificationcenter;

    # config.json, mirrors the old dunst geometry/timeouts.
    settings = {
      positionX = "right";
      positionY = "top";
      layer = "overlay";
      control-center-layer = "top";
      layer-shell = true;
      cssPriority = "application";

      # Dunst equivalent: offset = "(50, 50)"
      control-center-margin-top = 10;
      control-center-margin-bottom = 10;
      control-center-margin-right = 10;
      control-center-margin-left = 10;

      timeout = 10; # seconds, for urgency normal
      timeout-low = 10;
      timeout-critical = 0;

      notification-window-width = 400;
      control-center-width = 400;
      control-center-height = 600;
      fit-to-screen = false;
      notification-icon-size = 48;
      notification-body-image-height = 100;
      notification-body-image-width = 200;
      image-visibility = "when-available";
      hide-on-action = true;
      hide-on-clear-all = false;
      enable-close-buttons = true;
      show-body-lines = 5;
      keyboard-shortcuts = true;

      # Widgets shown in the control center, top to bottom.
      widgets = [ "title" "dnd" "mpris" "volume" "backlight" "calendar" "notifications" ];
      widget-config = {
        # Currently playing media via MPRIS.
        mpris = {
          show-album-art = "always";
          autohide = true;
        };
        # Volume slider (PulseAudio default sink).
        volume = {
          label = "Volume";
        };
        # Brightness slider. Only the internal panel (intel_backlight) is
        # controllable this way; external monitors need DDC/CI instead.
        backlight = {
          label = "Brightness";
          device = "intel_backlight";
        };
        calendar = {
          show-week-numbers = true;
        };
      };

      # Volume/brightness OSD notifications (sent by volume.sh / brightness.sh):
      # show as top-right popups, but keep them out of the Mod+N panel.
      notification-visibility = {
        volume = {
          state = "transient";
          summary = "^Volume:";
        };
        brightness = {
          state = "transient";
          summary = "^Brightness:";
        };
      };

      icons = {
        icon-theme = "Adwaita";
        icon-path = "${pkgs.adwaita-icon-theme}/share/icons/Adwaita";
      };
    };

    # style.css, Tokyo Night via Stylix. Rounded, offset top-right like dunst.
    style = ''
      * {
        font-family: 'Noto Sans';
      }

      @define-color base00 ${c.base00};
      @define-color base01 ${c.base01};
      @define-color base02 ${c.base02};
      @define-color base03 ${c.base03};
      @define-color base04 ${c.base04};
      @define-color base05 ${c.base05};
      @define-color base06 ${c.base06};
      @define-color base07 ${c.base07};
      @define-color base08 ${c.base08};
      @define-color base09 ${c.base09};
      @define-color base0A ${c.base0A};
      @define-color base0B ${c.base0B};
      @define-color base0C ${c.base0C};
      @define-color base0D ${c.base0D};
      @define-color base0E ${c.base0E};
      @define-color base0F ${c.base0F};

      /* --- Floating notifications --- */
      .floating-notifications.background .notification-row .notification-background {
        background: transparent;
      }

      .floating-notifications.background .notification-row .notification {
        background: @base00;
        border-radius: 6px;
        border: 1px solid ${mkRgba "base05" "0.1"};
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
        padding: 0;
        margin: 8px 10px;
      }

      .notification {
        color: @base05;
        border-radius: 6px;
      }

      .notification-content {
        background: transparent;
        padding: 10px;
      }

      .notification-default-action,
      .notification-action {
        border-radius: 6px;
      }

      .notification-default-action:hover,
      .notification-action:hover {
        background: ${mkRgba "base01" "1"};
      }

      .notification-action:active {
        background: @base0F;
        color: @base05;
      }

      .notification-icon {
        margin-right: 10px;
      }

      .summary {
        color: @base05;
        font-weight: 600;
      }

      .body {
        color: @base06;
      }

      .time {
        color: @base04;
      }

      .notification.low {
        border: 1px solid @base03;
      }

      .notification.normal {
        border: 1px solid @base0D;
      }

      .notification.critical {
        border: 1px solid @base08;
      }

      .notification.low progress {
        background: @base03;
      }

      .notification.normal progress {
        background: @base0F;
      }

      .notification.critical progress {
        background: @base08;
      }

      progress,
      progressbar,
      trough {
        border-radius: 6px;
        border: 1px solid @base0D;
      }

      trough {
        background: @base01;
      }

      .close-button {
        background: @base08;
        color: @base00;
        border-radius: 6px;
      }

      .close-button:hover {
        background: lighter(@base08);
      }

      .control-center-clear-all {
        color: @base05;
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 6px;
      }

      .control-center-clear-all:hover {
        background: @base02;
      }

      .control-center-clear-all:disabled {
        color: @base04;
        background: @base01;
      }

      /* --- Control center --- */
      .control-center {
        background: @base00;
        border: 1px solid ${mkRgba "base05" "0.1"};
        border-radius: 10px;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
        color: @base05;
        padding: 8px;
      }

      .control-center .notification-row .notification-background {
        background: transparent;
        color: @base05;
      }

      .control-center .notification-row .notification-background:hover {
        background: ${mkRgba "base01" "0.5"};
      }

      .control-center .notification-row .notification-background:active {
        background: @base0F;
        color: @base05;
      }

      .widget-title {
        color: @base05;
        margin: 0.5rem;
      }

      .widget-title > button {
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 6px;
        color: @base05;
      }

      .widget-title > button:hover {
        background: @base02;
      }

      .widget-dnd {
        color: @base05;
      }

      .widget-dnd > switch {
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 12px;
      }

      .widget-dnd > switch slider {
        background: @base06;
        border-radius: 10px;
      }

      .widget-dnd > switch:checked {
        background: @base0F;
      }

      .widget-mpris {
        color: @base05;
      }

      .widget-mpris .widget-mpris-player {
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 6px;
      }

      .widget-mpris .widget-mpris-player button {
        color: @base05;
        border-radius: 6px;
      }

      .widget-mpris .widget-mpris-player button:hover {
        background: @base02;
      }

      .widget-mpris .widget-mpris-player > box > button {
        border: 1px solid @base0D;
      }

      .widget-mpris .widget-mpris-player > box > button:hover {
        background: @base02;
      }

      /* --- Volume & Backlight sliders --- */
      .widget-volume,
      .widget-backlight {
        padding: 8px 12px;
        margin: 4px 8px;
        color: @base05;
        background: transparent;
        border-radius: 6px;
      }

      .widget-volume label,
      .widget-backlight label {
        color: @base05;
        font-size: 1rem;
      }

      .widget-volume > box > button,
      .widget-backlight > box > button {
        color: @base05;
        background: transparent;
        border: none;
        border-radius: 6px;
      }

      .widget-volume > box > button:hover,
      .widget-backlight > box > button:hover {
        background: @base02;
      }

      .widget-volume scale trough,
      .widget-backlight scale trough {
        min-height: 6px;
        border-radius: 6px;
        background: @base01;
        border: 1px solid @base0D;
      }

      .widget-volume scale highlight,
      .widget-backlight scale highlight {
        min-height: 6px;
        border-radius: 6px;
        background: @base0C;
      }

      .widget-volume scale slider,
      .widget-backlight scale slider {
        min-width: 12px;
        min-height: 12px;
        border-radius: 50%;
        background: @base05;
        border: none;
      }

      .per-app-volume {
        background: @base01;
        border-radius: 6px;
        margin: 4px 8px;
      }

      /* --- Calendar --- */
      .widget-calendar {
        padding: 12px;
        margin: 4px 8px;
        background: transparent;
        border-radius: 6px;
        color: @base05;
      }

      .widget-calendar .day-label {
        font-size: 1.1rem;
        font-weight: bold;
        color: @base05;
        margin-bottom: 2px;
      }

      .widget-calendar .date-label {
        font-size: 1.4rem;
        color: @base05;
        opacity: 0.8;
        margin-bottom: 8px;
      }

      .widget-calendar calendar {
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 6px;
        padding: 8px;
        color: @base05;
        font-size: 0.9rem;
      }

      .widget-calendar calendar.header {
        color: @base05;
      }

      .widget-calendar calendar.button {
        color: @base0C;
        border-radius: 4px;
      }

      .widget-calendar calendar.button:hover {
        background: @base02;
      }

      .widget-calendar calendar:selected {
        background: @base0F;
        color: @base05;
        border-radius: 4px;
      }

      .widget-buttons-grid > button {
        color: @base05;
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 6px;
      }

      .widget-buttons-grid > button:hover {
        background: @base02;
      }

      .widget-buttons-grid > button:active {
        background: @base0F;
      }
    '';
  };
}
