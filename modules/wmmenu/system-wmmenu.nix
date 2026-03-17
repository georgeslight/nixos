{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "system-wmmenu";
      runtimeInputs = [
        pkgs.rofi
        pkgs.pyprland
      ];
      text = ''
        pyprCommand="pypr toggle"
        # Options
        bluetooth="󰂯  Bluetooth"
        wifi="󰖩  Wifi"
        audio="  Audio"
        monitors="󰍺  Monitors"
        brightness="  Brightness"
          
        chosen=$(printf '%s\n%s\n%s\n%s\n%s' "$bluetooth" "$wifi" "$audio" "$monitors" "$brightness" | rofi -dmenu -i -no-fixed-num-lines -lines 4 -theme-str 'window {width: 500;} inputbar {enabled: false;} listview {scrollbar: false;} element {padding: 10px 10px 10px 30px; children: [element-text];}')

        case "$chosen" in
        "$bluetooth")
          $pyprCommand bluetui
          ;;
        "$wifi")
          $pyprCommand impala
          ;;
        "$audio")
          $pyprCommand wiremix
          ;;
        "$monitors")
          $pyprCommand monitui
          ;;
        "$brightness") ;;
        *)
          if [ "''${1:-}" = "from_menu" ]; then
            wmmenu
          else
            exit 0
          fi
          ;;
        esac
      '';
    })
  ];
}
