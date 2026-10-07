{ pkgs, ... }:

{
  imports = [
    ./system-wmmenu.nix
    ./power-wmmenu.nix
    ./gomodoro-wmmenu.nix
  ];

  home.packages = [
    (pkgs.writeShellApplication {
      name = "wmmenu";
      runtimeInputs = [
        pkgs.rofi
        pkgs.pyprland
        pkgs.librewolf
        pkgs.jq
        pkgs.rofimoji
      ];
      text = ''
          # Options
         apps="🚀 Apps"
         packages="📦 NS Packages"
         home_search="🌐 Search Home"
         nix_search="🌐 Search Nix"
         emojis="🤨 Emojis"
         system="🔧 System"
         gomodoro="󰔟 Gomodoro"
         power="⚡ Power"

         chosen=$(printf '%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s' "$apps" "$packages" "$home_search" "$nix_search" "$emojis" "$system" "$gomodoro" "$power" | rofi -dmenu -i -no-fixed-num-lines -lines 3 -theme-str 'window {width: 500;} inputbar {enabled: false;} listview {scrollbar: false;} element {padding: 10px 10px 10px 30px; children: [element-text];}')

         case "$chosen" in
         "$apps")
          rofi -show drun
          exit 0
          ;;
        "$nix_search")
          query=$(rofi -dmenu -p "Search query for NixOS packages:")
          if [ -n "$query" ]; then
            encoded=$(jq -sRr @uri <<< "$query")
            librewolf "https://search.nixos.org/packages?channel=26.05&include_modular_service_options=1&include_nixos_options=1&query=$encoded"
          fi
          exit 0
          ;;
        "$home_search")
          query=$(rofi -dmenu -p "Search query for MyNixOS:")
          if [ -n "$query" ]; then
            encoded=$(jq -sRr @uri <<< "$query")
            librewolf "https://mynixos.com/search?q=$encoded"
          fi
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
        "$gomodoro")
          gomodoro-wmmenu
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
