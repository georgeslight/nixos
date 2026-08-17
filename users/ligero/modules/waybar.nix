{ config, pkgs, ... }:

let
  gomodoro = pkgs.callPackage ./gomodoro.nix { };
  # Theme colors from Stylix. Change the scheme in stylix.nix and
  # everything here follows.
  c = config.lib.stylix.colors.withHashtag;
  rgb = config.lib.stylix.colors;
  mkRgba = base: alpha: "rgba(${rgb."${base}-rgb-r"}, ${rgb."${base}-rgb-g"}, ${rgb."${base}-rgb-b"}, ${alpha})";
in
{
  # We theme waybar's colors manually below (from Stylix) instead of using the
  # stylix waybar target, which would override this custom layout.
  stylix.targets.waybar.enable = false;

  programs.waybar = {
    package = pkgs.waybar;
    enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 20;

        modules-left = [
          "custom/rofi"
          "hyprland/workspaces"
          "custom/gomodoro"
        ];
        modules-center = [
          "clock"
        ];
        modules-right = [
          "cpu"
          "memory"
          "bluetooth"
          "network"
          "pulseaudio"
          "backlight"
          "battery"
          "group/power"
        ];

        "custom/gomodoro" = {
          exec = "gomodoro";
          return-type = "json";
          on-click = "gomodoro toggle";
          on-click-right = "gomodoro-wmmenu";
        };
        "custom/rofi" = {
          format = "";
          on-click = "wmmenu";
          tooltop = false;
        };
        "hyprland/workspaces" = {
          format = "{name} : {icon}";
          format-icons = {
            active = "";
            default = "";
          };
        };
        "clock" = {
          timezone = "Europe/Berlin";
          tooltip = true;
          tooltip-format = "<tt>{calendar}</tt>";
          calendar = {
            format = {
              today = "<span color='${c.base0C}'><b>{}</b></span>";
            };
          };
          format = "  {:%H:%M - %A, %d}";
          interval = 1;
          on-click = "pypr toggle calcure";
        };
        "cpu" = {
          interval = 1;
          format = "  {icon0}{icon1}{icon2}{icon3} {usage:>2}%";
          format-icons = [
            "▁"
            "▂"
            "▃"
            "▄"
            "▅"
            "▆"
            "▇"
            "█"
          ];
          on-click = "pypr toggle btop";
        };
        "memory" = {
          interval = 30;
          format = "  {used:0.1f}G/{total:0.1f}G";
          tooltip-format = "Memory";
          on-click = "pypr toggle htop";
        };
        "bluetooth" = {
          format = "󰂯";
          format-on = "{icon}";
          format-off = "{icon}";
          format-connected = "{icon}";
          format-icons = {
            on = "󰂯";
            off = "󰂲";
            connected = "󰂱";
          };
          on-click = "pypr toggle bluetui";
          tooltip-format-connected = "{device_enumerate}";
        };
        "network" = {
          format = "";
          format-wifi = "{icon}  {signalStrength}%";
          format-ethernet = "󰈀";
          format-disconnected = "󰖪";
          format-icons = [
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];
          tooltip-format = "{essid} ({signalStrength}%)";
          on-click = "pypr toggle impala";
        };
        "pulseaudio" = {
          format = "{icon}  {volume}%";
          tooltip = false;
          format-muted = " Muted";
          on-click = "pypr toggle wiremix";
          on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && paplay ~/.sounds/audio-volume-change.oga";
          on-scroll-up = "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && paplay ~/.sounds/audio-volume-change.oga";
          on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && paplay ~/.sounds/audio-volume-change.oga";
          scroll-step = 5;
          format-icons = {
            headphone = "";
            hands-free = "";
            headset = "";
            phone = "";
            portable = "";
            car = "";
            default = [
              ""
              ""
              ""
            ];
          };
        };
        "pulseaudio#microphone" = {
          format = "{format_source}";
          format-source = " {volume}%";
          format-source-muted = " Muted";
          on-click = "pamixer --default-source -t";
          on-scroll-up = "pamixer --default-source -i 5";
          on-scroll-down = "pamixer --default-source -d 5";
          scroll-step = 5;
        };
        "backlight" = {
          device = "intel_backlight";
          format = "{icon}  {percent}%";
          format-icons = [
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            "󰽢"
          ];
          on-scroll-up = "brightnessctl set 1%+";
          on-scroll-down = "brightnessctl set 1%-";
        };
        "battery" = {
          states = {
            good = 95;
            warning = 30;
            critical = 20;
          };
          format = "{icon} {capacity}%";
          format-charging = " {capacity}%";
          format-plugged = " {capacity}%";
          format-alt = "{time} {icon}";
          format-icons = [
            "󰂎"
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
        };
        "group/power" = {
          format = "";
          on-click = "";
          tooltip = false;
          orientation = "inherit";
          drawer = {
            transition-duration = 500;
            children-class = "power-child";
            transition-left-to-right = false;
          };
          modules = [
            "custom/power"
            "custom/lock"
            "custom/quit"
            "custom/reboot"
          ];

        };
        "custom/quit" = {
          format = "󰈆";
          tooltip = true;
          tooltip-format = "Quit";
          on-click = "hyprctl dispatch exit";
        };
        "custom/lock" = {
          format = "󰍁";
          tooltip = true;
          tooltip-format = "Lock";
          on-click = "hyprlock";
        };
        "custom/reboot" = {
          format = "󰜉";
          tooltip = true;
          tooltip-format = "Reboot";
          on-click = "reboot";
        };
        "custom/power" = {
          format = "";
          tooltip = true;
          tooltip-format = "Shutdown";
          on-click = "shutdown now";
        };
        "group/cpu-load" = {
          orientation = "inherit";
          drawer = {
            transition-duration = 500;
            children-class = "cpu-load-child";
            transition-left-to-right = false;
          };
          modules = [
            "cpu"
            "load"
          ];
        };
      };
    };

    style = ''
      /* --- Global Styles --- */
      * {
        font-family: 'SF Pro Text', 'Inter', 'Segoe UI, NotoSans Nerd Font', sans-serif;
        font-size: 13px;
        min-height: 0;
        padding-right: 0px;
        padding-left: 0px;
        padding-bottom: 0px;
      }

      /* --- Waybar Container --- */
      #waybar {
        background: rgba(0, 0, 0, 0);
        color: ${c.base05};
         margin: 0px;
         font-weight: 500;
       }
        
       /* --- Left Modules --- */
       #custom-rofi,
       #workspaces {
       background-color: ${c.base00};
         padding: 0.3rem 0.7rem;
         margin: 5px 0px;
         /* 5px top/bottom margin, 0px left/right (base for individual control) */
         border-radius: 0px;
         /* 6px */
         /* These modules are always rounded */
         box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
         min-width: 0;
         border: none;
         /* Transition for background-color and color only */
         transition: background-color 0.2s ease-in-out, color 0.2s ease-in-out;
         /* padding: 2px; */
         /* margin-left: 7px; */
         /* Margin from the far left edge */
         /* margin-right: 5px; */
         /* Spacing after the workspaces module */
       }

       #custom-rofi {
         color: ${c.base0C};
         margin-left: 7px;
         border-top-left-radius: 6px;
         border-bottom-left-radius: 6px;
       }

       #custom-rofi:hover {
         background: ${mkRgba "base01" "1"};
       }

       #workspaces {
         border-top-right-radius: 6px;
         border-bottom-right-radius: 6px;
         margin-right: 7px;
       }

       #workspaces button {
         background: rgba(23, 23, 23, 0.0);
         color: ${c.base0E};
         padding: 0.3rem 0.6rem;
         transition: all 0.2s ease-in-out;
         border: none;
         outline: none;
       }

       #workspaces button.active {
         color: ${c.base0C};
         background-color: ${mkRgba "base0C" "0.1"};
         box-shadow: inset 0 0 0 1px ${mkRgba "base0C" "0.2"};
       }

       #workspaces button:hover {
         background: ${mkRgba "base01" "1"};
         /* Reference bright hover color */
         color: ${c.base05};
       }

       /* --- Center Module -- */
       #clock {
         color: ${c.base0E};
         background-color: ${c.base00};
         padding: 0.3rem 0.7rem;
         margin: 5px 0px;
         border-radius: 6px;
         /* This module is always rounded */
         box-shadow: 0 1px 3px ${mkRgba "base0C" "0.2"};
         min-width: 0;
         border: none;
         transition: background-color 0.2s ease-in-out, color 0.2s ease-in-out;
       }

       #clock:hover {
         background: ${mkRgba "base01" "1"};
       }

       /* --- Gomodoro --- */
       #custom-gomodoro {
         background-color: ${c.base00};
         padding: 0.3rem 0.7rem;
         margin: 5px 7px 5px 0px;
         border-radius: 6px;
         min-width: 0;
         border: none;
         transition: background-color 0.2s ease-in-out, color 0.2s ease-in-out;
       }

       #custom-gomodoro.work { color: ${c.base0B}; }
       #custom-gomodoro.break { color: ${c.base0C}; }
       #custom-gomodoro.long-break { color: ${c.base0E}; }
       #custom-gomodoro.paused { color: ${c.base03}; }

       #custom-gomodoro:hover {
         background: ${mkRgba "base01" "1"};
       }

       /* --- Right Modules --- */
       #cpu,
       #memory {
         background-color: ${c.base00};
         padding: 0.3rem 0.7rem;
         margin: 5px 0px;
         border-radius: 0;
         box-shadow: none;
         min-width: 0;
         border: none;
         transition: background-color 0.2s ease-in-out, color 0.2s ease-in-out;
       }

       #cpu {
         color: ${c.base08};
         margin-left: 0px;
         border-top-left-radius: 6px;
         border-bottom-left-radius: 6px;
       }

       #memory {
         color: ${c.base0E};
         border-top-right-radius: 6px;
         border-bottom-right-radius: 6px;
         margin-right: 7px;
       }

       #cpu:hover,
       #memory:hover {
         background: ${mkRgba "base01" "1"};
         color: ${c.base05};
       }

       #bluetooth,
       #pulseaudio,
       #backlight,
       #network,
       #battery,
       #custom-lock,
       #custom-quit,
       #custom-reboot,
       #custom-power {
         background-color: ${c.base00};
         padding: 0.3rem 0.7rem;
         margin: 5px 0px;
         border-radius: 0;
         box-shadow: none;
         min-width: 0;
         border: none;
         transition: background-color 0.2s ease-in-out, color 0.2s ease-in-out;
       }

       #bluetooth:hover,
       #pulseaudio:hover,
       #backlight:hover,
       #network:hover,
       #custom-lock:hover,
       #custom-quit:hover,
       #custom-reboot:hover,
       #custom-power:hover,
       #battery:hover {
         background-color: ${mkRgba "base01" "1"};
       }

       #bluetooth {
         color: ${c.base0B};
         margin-left: 0px;
         border-top-left-radius: 6px;
         border-bottom-left-radius: 6px;
         font-size: 16px;
       }

       #network {
         color: ${c.base09};
       }

       #pulseaudio {
         color: ${c.base0C};
       }

       #backlight {
         color: ${c.base0A};
       }

       #battery {
         color: ${c.base0D};
       }

       #custom-power {
         color: ${c.base08};
         border-top-right-radius: 6px;
         border-bottom-right-radius: 6px;
         margin-right: 7px;
       }

       #custom-lock {
         color: ${c.base0C};
       }

       #custom-quit {
         color: ${c.base09};
       }

       #custom-reboot {
         color: ${c.base0E};
       }

       #custom-quit,
       #custom-lock,
       #custom-reboot {
         font-size: 16px;
       }

       /* --- Tooltip Styles --- */
       tooltip {
         background-color: ${c.base00};
         color: ${c.base05};
         padding: 5px 12px;
         margin: 5px 0px;
         border-radius: 6px;
         border: 1px solid ${mkRgba "base05" "0.1"};
         box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
         font-size: 12px;
       }

       tooltip label {
         font-size: 15px;
         padding: 8px 12px;
       }
    '';
  };
}
