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

        pick_rounds() {
          printf '1\n2\n3\n4\n5\n6\n7\n8' \
            | rofi -dmenu -i -no-fixed-num-lines -p "Rounds" \
              -theme-str 'window {width: 300;} listview {scrollbar: false;}'
        }

        apply_preset() {
          rounds=$(pick_rounds)
          [ -z "$rounds" ] && exit 0
          gomodoro set-work "$1"
          gomodoro set-break "$2"
          gomodoro set-long-break "$3"
          gomodoro set-rounds "$rounds"
          gomodoro stop
          gomodoro start
        }

        case "$chosen" in
        "$preset_25")
          apply_preset 25 5 15
          ;;
        "$preset_50")
          apply_preset 50 10 30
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
