{ pkgs, ... }:

{
  imports = [
    ./system-wmmenu.nix
    ./power-wmmenu.nix  
  ];
  
  home.packages = [
    (pkgs.writeShellApplication {
      name = "wmmenu";
      runtimeInputs = [
        pkgs.rofi
        pkgs.pyprland
        pkgs.rofimoji
      ];
      text = ''
          # Options
         apps="🚀 Apps"
         find="🔍 Find"
         packages="📦 Packages"
         emojis="🤨 Emojis"
         system="🔧 System"
         power="⚡ Power"

         chosen=$(printf '%s\n%s\n%s\n%s\n%s\n%s' "$apps" "$find" "$packages" "$emojis" "$system" "$power" | rofi -dmenu -i -no-fixed-num-lines -lines 3 -theme-str 'window {width: 500;} inputbar {enabled: false;} listview {scrollbar: false;} element {padding: 10px 10px 10px 30px; children: [element-text];}')

         case "$chosen" in
         "$apps")
          rofi -show drun
          exit 0
          ;;
        "$find")
          rofi -show recursivebrowser
          exit 0
          ;;
        "$packages")
          pypr toggle ns
          exit 0
          ;;
        "$emojis")
          rofimoji --action copy
          exit 0
          ;;
        "$system")
          system-wmmenu
          exit 0
          ;;
        "$power")
          power-wmmenu
          exit 0
          ;;
        *)
          exit 0
          ;;
        esac
      '';
    })
  ];
}
