{
  lib,
  pkgs,
  pkgs-unstable,
  osConfig,
  ...
}:
let
  monitui = pkgs.callPackage ./modules/monitui.nix { };
  d4s = pkgs.callPackage ./modules/d4s.nix { };
  # gomodoro = pkgs.callPackage ./modules/gomodoro.nix { };
  # chronos = pkgs.callPackage ./modules/chronos.nix { };
in
{
  imports = [
    ./modules/zsh.nix
    ./modules/yazi.nix
    ./modules/rofi.nix
    ./modules/icons.nix
    ./modules/gtk.nix
    ./modules/ghostty.nix
    ./modules/kitty.nix
    ./modules/nix-search-tv.nix
    # ./modules/waybar.nix
    ./modules/wayle.nix
    ./modules/wmmenu/wmmenu.nix
    ./modules/librewolf.nix
    ./modules/btop.nix
    ./modules/lazygit.nix
    ./modules/tmux.nix
    # ./modules/claude.nix
    # ./modules/crush.nix
    # ./modules/zed.nix
    ./modules/tmux.nix
    # ./modules/nvf/default.nix
    ./modules/nixvim/default.nix
    # ./modules/emacs.nix
    # ./modules/lazysql.nix
    # ./modules/lazyvim.nix
    # ./modules/minimax.nix
    # ./modules/yazelix.nix
    # ./modules/zellij.nix
  ]
  ++ (lib.optionals (osConfig.services.desktopManager.gnome.enable or false) [
    ./modules/gnome.nix
  ])
  ++ (lib.optionals (osConfig.programs.hyprland.enable or false) [
    ./modules/hyprland.nix
    ./modules/hyprpaper.nix
    ./modules/hyprsunset.nix
    ./modules/hyprlock.nix
    ./modules/hypridle.nix
    ./modules/pyprland.nix
    ./modules/hypr-scripts.nix
  ]);

  home.packages = with pkgs; [
    monitui
    d4s
    # gomodoro
    # chronos

    pciutils

    # Terminals
    # ghostty
    # kitty is managed by modules/kitty.nix

    # Waybar TUIs
    # btop                   # memory stats
    impala # network
    wiremix # audio
    bluetui # bluetooth
    pulseaudio # sound server
    bc # software calculator
    htop # process viewer
    calcure # calendar
    # pkgs-unstable.logseq # note-taking app
    glow # render markdown on the CLI, with pizzazz
    codecrafters-cli

    # TUIs
    pi-coding-agent
    gitu
    opencode

    # Apps
    # librewolf is managed by modules/librewolf.nix
    # brave
    # yazi # installed in modules
    # protonmail-desktop # only with subscription
    thunderbird
    proton-pass
    signal-desktop
    whatsapp-electron
    krita
    discord
    onlyoffice-desktopeditors
    spotify
    kdePackages.okular
    element-desktop
    brave

    # Dev
    pkgs-unstable.go
    gcc
    yaak
    # lazygit
    # lazydocker
    tig
    # pkgs-unstable.claude-code
    minikube
    kubectl
    tilt
    pkgs-unstable.dbeaver-bin
    # pkgs-unstable.beekeeper-studio
    devenv

    # Game
    # steam

    # Learn

    # Others
    wl-clipboard # Comand-line copy/paste utilities for Wayland
    # libnotify # notify-send for gomodoro notifications
    pkgs.adwaita-icon-theme # icon theme for notifications
  ];

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";
  home.stateVersion = "26.05";

  home.sessionVariables = {
    GOTOOLCHAIN = "local";
    EDITOR = "hx";
    DOCKER_HOST = "unix://$XDG_RUNTIME_DIR/podman/podman.sock";
    BROWSER = "librewolf";
    PDFVIEWER = "okular";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
