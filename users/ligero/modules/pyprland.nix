{ config, pkgs, pkgs-unstable, ... }:

let
  ffpwaConfig = builtins.fromJSON (
    builtins.readFile "${config.home.homeDirectory}/.local/share/firefoxpwa/config.json"
  );
  deepseekProfile = builtins.head (
    builtins.filter (p: p.name == "DeepSeek") (builtins.attrValues ffpwaConfig.profiles)
  );
  deepseekSiteUlid = builtins.head deepseekProfile.sites;
  deepseekProfileUlid = deepseekProfile.ulid;
in
{
  home.packages = with pkgs; [ pyprland ];

  # Manually create the config file
  home.file.".config/pyprland/pyprland.toml".text = ''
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
    command = "${pkgs-unstable.firefoxpwa}/share/firefoxpwa/runtime/firefox --class FFPWA-${deepseekSiteUlid} --name FFPWA-${deepseekSiteUlid} --profile ${config.home.homeDirectory}/.local/share/firefoxpwa/profiles/${deepseekProfileUlid} --pwa ${deepseekSiteUlid}"
    class = "FFPWA-${deepseekSiteUlid}"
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

    [scratchpads.rebuild]
    animation = "fromTop"
    command = "kitty --class kitty-rebuild -e sh -c 'sudo nixos-rebuild switch --impure --flake $HOME/nixos; echo \"\n\n========== Done. Press Enter to close... ==========\"; read '"
    class = "kitty-rebuild"
    position = "20% 20%"
    size = "60% 60%"
    max-size = "1920px 100%"
    margin = 50
    lazy = true
  '';
}
