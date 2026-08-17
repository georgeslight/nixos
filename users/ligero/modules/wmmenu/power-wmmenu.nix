{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "power-wmmenu";
      runtimeInputs = [
        pkgs.rofi
        pkgs.hyprlock
        pkgs.systemd
        pkgs.util-linux
        pkgs.hyprland
      ];
      text = ''
        # Options
        lock="🔒 Lock"
        suspend="💤 Suspend"
        reboot="🥾 Reboot"
        shutdown="🤐 Shutdown"
        logout="👋 Logout"
      
        chosen=$(printf '%s\n%s\n%s\n%s\n%s' "$lock" "$suspend" "$reboot" "$shutdown" "$logout" | rofi -dmenu -i -no-fixed-num-lines -lines 5 -theme-str 'window {width: 400;} inputbar {enabled:false;} listview {scrollbar: false;} element { padding: 10px 10px 10px 30px; children: [element-text];}')
      
        case "$chosen" in
        "$lock")
          hyprlock
          ;;
        "$suspend")
          systemctl suspend
          ;;
        "$reboot")
          reboot
          ;;
        "$shutdown")
          shutdown now
          ;;
        "$logout")
          hyprctl dispatch exit
          ;;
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
