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
    # WhatsApp's WebRTC pipeline prefers WebGPU for camera capture and video
    # rendering. On Electron/Intel/Wayland that path produces corrupted, tiled
    # video frames; disabling WebGPU forces the WebGL fallback.
    postFixup =
      (old.postFixup or "")
      + ''
        substituteInPlace $out/bin/whatsapp-electron \
          --replace-fail ' "$@"' ' --disable-features=WebGPUService "$@"'
      '';
  });

  # Drop minikube's kubectl symlink; it collides with standalone kubectl.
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

  # Packages installed for the user on every host (NixOS desktop and WSL
  # alike) — cross-platform CLI/TUI tools only.
  userPackages = with pkgs; [
    bc # software calculator
    htop # process viewer
    # calcure # calendar
    glow # render markdown on the CLI
    codecrafters-cli
    pkgs-unstable.superfile

    # Coding agents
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
    gh
  ];

  # Packages only installed for the user on the NixOS desktop: GUI apps and
  # hardware-dependent tools that don't make sense (or don't work) under WSL.
  desktopUserPackages = with pkgs; [
    pciutils

    # TUIs / status (need real hardware)
    impala # network
    wiremix # audio
    bluetui # bluetooth
    pulseaudio # sound server

    # Apps
    thunderbird
    proton-pass
    whatsapp-electron
    krita
    discord
    onlyoffice-desktopeditors
    kdePackages.okular
    element-desktop
    brave

    # Dev (GUI)
    yaak
    pkgs-unstable.dbeaver-bin

    # Others
    adwaita-icon-theme # icon theme for notifications
  ];
in
{
  inherit systemPackages userPackages desktopUserPackages;
}
