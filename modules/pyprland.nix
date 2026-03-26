{ config, pkgs, ... }:

{
  home.packages = with pkgs; [ pkgs.pyprland ];

  # Manually create the config file
  home.file.".config/hypr/pyprland.toml".text = ''
    [pyprland]
    plugins = [
      "scratchpads"
    ]

    [scratchpads.term]
    # animation = null
    command = "kitty --class kitty-dropterm"
    position = "10% 10%"
    class = "kitty-dropterm"
    size = "80% 80%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.bluetui]
    animation = "fromTop"
    command = "kitty --class kitty-bluetui -e bluetui"
    class = "kitty-bluetui"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.impala]
    animation = "fromTop"
    command = "kitty --class kitty-impala -e impala"
    class = "kitty-impala"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.wiremix]
    animation = "fromTop"
    command = "kitty --class kitty-wiremix -e wiremix"
    class = "kitty-wiremix"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.hyprdynamicmonitors]
    animation = "fromTop"
    command = "kitty --class kitty-hyprdynamicmonitors -e hyprdynamicmonitors tui"
    class = "kitty-hyprdynamicmonitors"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.yazi]
    animation = "fromTop"
    command = "kitty --class kitty-yazi -e yazi"
    class = "kitty-yazi"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.deepseek]
    animation = "fromTop"
    command = "/home/ligero/.local/share/firefoxpwa/runtime/firefox --class FFPWA-01KABK1AMP4F37BGP03VY5MWBE --name FFPWA-01KABK1AMP4F37BGP03VY5MWBE --profile /home/ligero/.local/share/firefoxpwa/profiles/01KABK1AKEY0ZAYXA82CS7AQVX --pwa 01KABK1AMP4F37BGP03VY5MWBE"
    class = "FFPWA-01KABK1AMP4F37BGP03VY5MWBE"
    position = "10% 10%"
    size = "80% 80%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.calcure]
    animation = "fromTop"
    command = "kitty --class kitty-calcure -e calcure"
    class = "kitty-calcure"
    position = "20% 4%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    unfocus = "hide"
    lazy = true

    [scratchpads.ns]
    animation = "fromTop"
    command = "kitty --class kitty-ns -e ns"
    class = "kitty-ns"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.monitui]
    animation = "fromTop"
    command = "kitty --class kitty-monitui -e monitui"
    class = "kitty-monitui"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.btop]
    animation = "fromTop"
    command = "kitty --class kitty-btop -e btop"
    class = "kitty-btop"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true

    [scratchpads.htop]
    animation = "fromTop"
    command = "kitty --class kitty-htop -e htop"
    class = "kitty-htop"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true
  '';
}
