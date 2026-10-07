{
  pkgs,
  pkgs-unstable ? pkgs,
  lib,
}:
let
  # Packages installed in the system profile (shared across all hosts).
  systemPackages =
    with pkgs;
    [
      # System / shell essentials
      git
      vim
      curl
      wget
      unzip
      gnumake
      libnotify
      nautilus
      alejandra
      blueman
      clipse
      fzf
      zoxide
      ripgrep
      eza
      fd

      # Hardware / media access
      brightnessctl
      pamixer
      playerctl
      pavucontrol

      # Hyprland helpers
      hyprshot
      hyprpicker

      # TUIs
      lazygit
      lazydocker
      btop
      powertop
      fastfetch

      # GUIs
      obsidian
      vlc
      signal-desktop

      # Development tools
      github-desktop
      gh

      # Containers / media
      docker-compose
      ffmpeg
    ]
    ++ lib.optionals (pkgs.system == "x86_64-linux") [
      typora
      dropbox
      spotify
    ];

  # Packages installed into the user's Home Manager profile.
  homePackages =
    with pkgs;
    [
      pciutils

      # TUIs / status
      impala # network
      wiremix # audio
      bluetui # bluetooth
      pulseaudio # sound server
      bc # software calculator
      htop # process viewer
      calcure # calendar
      glow # render markdown on the CLI
      codecrafters-cli

      # Coding agents
      pi-coding-agent
      gitu
      opencode

      # Apps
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
      tig
      minikube
      kubectl
      tilt
      pkgs-unstable.dbeaver-bin
      devenv

      # Others
      wl-clipboard
      adwaita-icon-theme # icon theme for notifications
    ];
in
{
  inherit systemPackages homePackages;
}
