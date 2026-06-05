{ pkgs, ... }:

let
  gomodoro = pkgs.callPackage ../gomodoro.nix { };
in
{
  home.packages = [
    # gomodoro
    (pkgs.writeShellApplication {
      name = "gomodoro-wmmenu";
      runtimeInputs = [
        pkgs.rofi
        gomodoro
      ];
      text = ''
        preset_25="󰔟  25/5 Gomodoro"
        preset_50="󰔟  50/10 Deep Work"
        # preset_custom="󱑸  Custom"
        cmd_toggle="⏯  Toggle"
        cmd_skip="⏭  Skip"
        cmd_reset="↺  Reset"
        cmd_stop="✕  Stop"

        chosen=$(printf '%s\n%s\n%s\n%s\n%s\n%s' \
          "$preset_25" "$preset_50" \
          "$cmd_toggle" "$cmd_skip" "$cmd_reset" "$cmd_stop" \
          | rofi -dmenu -i -no-fixed-num-lines -lines 7 \
            -theme-str 'window {width: 500;} inputbar {enabled: false;} listview {scrollbar: false;} element {padding: 10px 10px 10px 30px; children: [element-text];}')

        case "$chosen" in
        "$preset_25")
          gomodoro -work 25 -break 5 start 
          ;;
        "$preset_50")
          gomodoro -work 50 -break 10 start 
          ;;
        "$cmd_toggle")
          gomodoro toggle
          ;;
        "$cmd_skip")
          gomodoro skip
          ;;
        "$cmd_reset")
          gomodoro reset
          ;;
        "$cmd_stop")
          gomodoro stop
          ;;
        *)
          exit 0
          ;;
        esac
      '';
    })
  ];
}
