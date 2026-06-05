{ pkgs, ... }:

let
  gomodoro = pkgs.buildGoModule {
    pname = "gomodoro";
    version = "0.1.0";
    src = /home/ligero/Projects/gomodoro;
    vendorHash = null;
  };
in
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "pomodoro-wmmenu";
      runtimeInputs = [ pkgs.rofi gomodoro ];
      text = ''
        preset_25="󰔟  25/5 Pomodoro"
        preset_50="󰔟  50/10 Deep Work"
        preset_custom="󱑸  Custom"
        cmd_toggle="⏯  Toggle"
        cmd_skip="⏭  Skip"
        cmd_reset="↺  Reset"
        cmd_stop="✕  Stop"

        chosen=$(printf '%s\n%s\n%s\n%s\n%s\n%s\n%s' \
          "$preset_25" "$preset_50" "$preset_custom" \
          "$cmd_toggle" "$cmd_skip" "$cmd_reset" "$cmd_stop" \
          | rofi -dmenu -i -no-fixed-num-lines -lines 7 \
            -theme-str 'window {width: 500;} inputbar {enabled: false;} listview {scrollbar: false;} element {padding: 10px 10px 10px 30px; children: [element-text];}')

        ask_rounds() {
          printf '1\n2\n3\n4\n5\n6\n7\n8' \
            | rofi -dmenu -i -p "Rounds:" \
              -theme-str 'window {width: 300;} listview {scrollbar: false;} element {padding: 8px 10px 8px 20px; children: [element-text];}'
        }

        start_gomodoro() {
          pkill -x gomodoro 2>/dev/null || true
          sleep 0.3
          nohup gomodoro "$@" > /dev/null 2>&1 &
        }

        case "$chosen" in
        "$preset_25")
          rounds=$(ask_rounds)
          if [ -z "$rounds" ]; then exit 0; fi
          start_gomodoro -work 25 -break 5 -rounds "$rounds" -persist
          ;;
        "$preset_50")
          rounds=$(ask_rounds)
          if [ -z "$rounds" ]; then exit 0; fi
          start_gomodoro -work 50 -break 10 -long-break 20 -rounds "$rounds" -persist
          ;;
        "$preset_custom")
          work=$(echo "" | rofi -dmenu -p "Work (minutes):")
          if [ -z "$work" ]; then exit 0; fi
          brk=$(echo "" | rofi -dmenu -p "Break (minutes):")
          if [ -z "$brk" ]; then exit 0; fi
          rounds=$(ask_rounds)
          if [ -z "$rounds" ]; then exit 0; fi
          start_gomodoro -work "$work" -break "$brk" -rounds "$rounds" -persist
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
          pkill -x gomodoro 2>/dev/null || true
          ;;
        *)
          exit 0
          ;;
        esac
      '';
    })
  ];
}
