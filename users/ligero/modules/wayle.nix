{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Theme colors from Stylix. Change the scheme in stylix.nix and
  # everything here follows.
  c = config.lib.stylix.colors.withHashtag;
in
{
  services.wayle = {
    enable = true;
    package = pkgs.wayle;

    settings = {
      bar = {
        scale = 0.85;
        bg = "transparent";
        border-color = "transparent";
        button-variant = "basic";

        layout = [
          {
            monitor = "*";
            show = true;
            left = [
              "custom-launcher"
              "hyprland-workspaces"
              "separator"
              "media"
            ];
            center = [ "clock" ];
            right = [
              "custom-cpu"
              "ram"
              "separator"
              "bluetooth"
              "network"
              "custom-audio"
              "brightness"
              # "hyprsunset"
              "battery"
              "notifications"
              "dashboard"
            ];
          }
        ];
      };

      styling.palette = {
        bg = c.base00;
        surface = c.base01;
        elevated = c.base02;
        fg = c.base05;
        fg-muted = c.base04;
        primary = c.base0D;
        red = c.base08;
        yellow = c.base0A;
        green = c.base0B;
        blue = c.base0C;
      };

      osd = {
        monitor = "DP-3";
      };

      modules = {
        clock = {
          format = "%H:%M - %a, %d %b";
          icon-bg-color = "transparent";
          icon-color = "#9a7fd4";
          label-color = "#9a7fd4";
        };

        "hyprland-workspaces" = {
          show-special = false;
        };

        notifications = {
          popup-monitor = "DP-3";
          icon-bg-color = "transparent";
          icon-color = c.base05;
          label-color = c.base05;
        };

        weather = {
          location = "Berlin";
        };

        ram = {
          format = "{{ used_gib }}G / {{ total_gib }}G";
          left-click = "pypr toggle htop";
          icon-bg-color = "transparent";
          icon-color = c.base0E;
          label-color = c.base0E;
        };

        bluetooth = {
          icon-bg-color = "transparent";
          icon-color = c.base0B;
          label-color = c.base0B;
          label-max-length = 10;
        };

        network = {
          icon-bg-color = "transparent";
          icon-color = c.base09;
          label-color = c.base09;
          label-max-length = 10;
        };

        brightness = {
          icon-bg-color = "transparent";
          icon-color = c.base0A;
          label-color = c.base0A;
        };

        # hyprsunset = {
        #   icon-bg-color = "transparent";
        #   icon-color = c.base04;
        #   label-color = c.base04;
        # };

        battery = {
          icon-bg-color = "transparent";
          icon-color = c.base0D;
          label-color = c.base0D;
        };

        dashboard = {
          icon-bg-color = "transparent";
          icon-color = c.base0F;
          label-color = c.base0F;
        };

        # CPU with per-core usage bars like waybar. The built-in cpu module
        # only exposes an overall percentage; a custom module renders one bar
        # per core plus the total.
        #
        # Volume with device-aware icon. The built-in volume module only shows
        # level icons; a custom module lets us show a headphone/headset icon
        # when audio output goes to a Bluetooth or USB device. The audio
        # dropdown and mute/scroll actions behave like the volume module.
        custom = [
          {
            id = "launcher";
            command = "echo";
            icon-name = "ld-rocket-symbolic";
            label-show = false;
            left-click = "wmmenu";
          }
          {
            id = "cpu";
            command = "$HOME/.config/hypr/bin/cpu.sh";
            interval-ms = 1000;
            format = "{{ output }}";
            icon-name = "ld-cpu-symbolic";
            icon-bg-color = "transparent";
            icon-color = c.base08;
            label-color = c.base08;
            left-click = "pypr toggle btop";
          }
          {
            id = "audio";
            command = "$HOME/.config/hypr/bin/audio.sh";
            interval-ms = 1000;
            format = "{{ percentage }}%";
            icon-names = [
              "ld-volume-symbolic"
              "ld-volume-1-symbolic"
              "ld-volume-2-symbolic"
            ];
            icon-map = {
              muted = "ld-volume-x-symbolic";
              headphone = "ld-headphones-symbolic";
              headset = "tb-headset-symbolic";
            };
            icon-bg-color = "transparent";
            icon-color = c.base0C;
            label-color = c.base0C;
            left-click = "dropdown:audio";
            middle-click = "wayle audio output-mute";
            scroll-up = "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
            scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          }
        ];
      };
    };
  };

  # Wayle creates a plain config.toml on first run; home-manager refuses to
  # replace unmanaged files, so force ownership of the generated config.
  xdg.configFile."wayle/config.toml".force = true;

  # The system LC_TIME is German (de_DE); force English weekday/month names
  # for wayle's clock so the bar shows "Thu" instead of "Do".
  systemd.user.services.wayle.Service.Environment = "LC_TIME=en_US.UTF-8";

  # Runtime overrides from the wayle settings GUI take precedence over
  # config.toml, so drop them on every switch to keep the declarative
  # config authoritative.
  home.activation.removeWayleRuntime = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    rm -f "$HOME/.config/wayle/runtime.toml"
  '';
}
