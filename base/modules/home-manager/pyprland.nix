{ lib, pkgs, pkgs-unstable, ... }:

let
  firefoxpwa = "${pkgs-unstable.firefoxpwa}/bin/firefoxpwa";
  jq = "${pkgs.jq}/bin/jq";

  writeConfig = pkgs.writeShellScript "write-pypr-config" ''
    FFPWA_CONFIG="$HOME/.local/share/firefoxpwa/config.json"
    DEEPSEEK_ULID=""
    if [ -f "$FFPWA_CONFIG" ]; then
      DEEPSEEK_ULID=$(${jq} -r '[.profiles[] | select(.name == "DeepSeek") | .sites[0]][0] // ""' "$FFPWA_CONFIG")
    fi

    mkdir -p "$HOME/.config/pypr"
    cat > "$HOME/.config/pypr/config.toml" <<EOF
[pyprland]
plugins = [
  "scratchpads"
]

[scratchpads.term]
command = "kitty --class kitty-dropterm"
position = "10% 10%"
class = "kitty-dropterm"
size = "80% 80%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.bluetui]
animation = "fromTop"
command = "kitty --class kitty-bluetui -e bluetui"
class = "kitty-bluetui"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.impala]
animation = "fromTop"
command = "kitty --class kitty-impala -e impala"
class = "kitty-impala"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.wiremix]
animation = "fromTop"
command = "kitty --class kitty-wiremix -e wiremix"
class = "kitty-wiremix"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.yazi]
animation = "fromTop"
command = "kitty --class kitty-yazi -e yazi"
class = "kitty-yazi"
position = "10% 10%"
size = "80% 80%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.deepseek]
animation = "fromTop"
command = "${firefoxpwa} site launch $DEEPSEEK_ULID"
class = "FFPWA-$DEEPSEEK_ULID"
position = "10% 10%"
size = "80% 80%"
max_size = "1920px 100%"
margin = 50
lazy = true
process_tracking = false

[scratchpads.calcure]
animation = "fromTop"
command = "kitty --class kitty-calcure -e calcure"
class = "kitty-calcure"
position = "20% 4%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
unfocus = "hide"
lazy = true

[scratchpads.ns]
animation = "fromTop"
command = "kitty --class kitty-ns -e ns"
class = "kitty-ns"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.monitui]
animation = "fromTop"
command = "kitty --class kitty-monitui -e monitui"
class = "kitty-monitui"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.btop]
animation = "fromTop"
command = "kitty --class kitty-btop -e btop"
class = "kitty-btop"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.htop]
animation = "fromTop"
command = "kitty --class kitty-htop -e htop"
class = "kitty-htop"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true

[scratchpads.rebuild]
animation = "fromTop"
command = "kitty --class kitty-rebuild -e sh -c 'sudo nixos-rebuild switch --flake \$HOME/nixos; echo \"\n\n========== Done. Press Enter to close... ==========\"; read '"
class = "kitty-rebuild"
position = "20% 20%"
size = "60% 60%"
max_size = "1920px 100%"
margin = 50
lazy = true
EOF
  '';
in
{
  home.packages = with pkgs; [ pyprland ];

  home.activation.pyprConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ${writeConfig}
  '';
}
