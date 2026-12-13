{
  pkgs,
  pkgs-unstable ? pkgs,
  lib,
}:
let
  # The upstream wrapper hardcodes X11 menu/titlebar offsets and always shows
  # its application menu. On Wayland/niri that leaves the bottom of the WhatsApp
  # view (including the message input bar) clipped. Patch it so the window is
  # frameless, the BrowserView fills the content area, and the "WhatsApp / Help"
  # menu bar auto-hides (press Alt to show it again). Close/hide the window via
  # the compositor or the tray icon.
  whatsapp-electron = pkgs.whatsapp-electron.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./whatsapp-electron.patch ];
  });

  # minikube ships a `kubectl` symlink that collides with the standalone
  # kubectl in the same Home Manager profile. Keep the standalone one.
  minikube = pkgs.minikube.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      rm -f $out/bin/kubectl
    '';
  });

  # Packages installed in the system profile (shared across all hosts).
  systemPackages =
    with pkgs;
    [
      # System / shell essentials
      git
      # vim
      curl
      wget
      unzip
      gnumake
      libnotify
      # nautilus
      # thunar
      alejandra
      blueman
      clipse
      fzf
      zoxide
      ripgrep
      eza
      fd
      pkgs-unstable.bitwarden-cli
      nodejs_22
      jq
      libargon2
      libsecret
      rustc
      cargo

      # Hardware / media access
      brightnessctl
      pamixer
      playerctl
      pavucontrol

      # TUIs
      lazygit
      lazydocker
      btop
      powertop
      fastfetch

      # GUIs
      vlc
      signal-desktop
      pinentry-qt

      # Containers / media
      docker-compose
      ffmpeg

      # Games
      steam
    ]
    ++ lib.optionals (pkgs.stdenv.hostPlatform.system == "x86_64-linux") [
      spotify
    ];

  # Packages installed into the user's Home Manager profile on every host
  # (NixOS desktop and WSL alike) — cross-platform CLI/TUI tools only.
  homePackages = with pkgs; [
    bc # software calculator
    htop # process viewer
    # calcure # calendar
    glow # render markdown on the CLI
    codecrafters-cli
    pkgs-unstable.superfile

    # Coding agents
    # pi-coding-agent comes from home-manager/ai/pi.nix.
    gitu
    opencode

    # Dev
    pkgs-unstable.go_1_27
    gcc
    gnumake
    tig
    minikube
    kubectl
    tilt
    devenv
    pkgs-unstable.codegraph
    pkgs-unstable.prek
    laravel
  ];

  # Packages only installed into the user's Home Manager profile on the
  # NixOS desktop: GUI apps and hardware-dependent tools that don't make
  # sense (or don't work) under WSL.
  homePackagesGui = with pkgs; [
    pciutils

    # TUIs / status (need real hardware)
    impala # network
    wiremix # audio
    bluetui # bluetooth
    pulseaudio # sound server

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

    # Dev (GUI)
    yaak
    pkgs-unstable.dbeaver-bin

    # Others
    wl-clipboard
    adwaita-icon-theme # icon theme for notifications
  ];
in
{
  inherit systemPackages homePackages homePackagesGui;
}
