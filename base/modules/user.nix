{
  config,
  lib,
  inputs,
  pkgs,
  pkgs-unstable,
  system,
  ...
}:

let
  packages = import ./packages.nix {
    inherit pkgs pkgs-unstable lib;
  };

  monitui = pkgs.callPackage ../pkgs/monitui.nix { };
  d4s = pkgs.callPackage ../pkgs/d4s.nix { };
  hangar = pkgs.callPackage ../pkgs/hangar.nix { };

  # DMS only accepts whole percentages and clamps the slider at 1%. Keep the
  # normal 1-100% curve, and dim through the gamma ramp for 0.9-0.0%.
  dmsPackage = (inputs.dms.packages.${system}.default).overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./dux-shell-brightness.patch ];
    postInstall = (old.postInstall or "") + ''
      ${pkgs.patch}/bin/patch -p1 -d "$out/share/quickshell/dms" < ${./dux-shell-brightness-qml.patch}
    '';
  });
  dcalPackage = inputs.dux-calendar.packages.${system}.default;

  ns = pkgs.writeShellApplication {
    name = "ns";
    runtimeInputs = with pkgs; [
      fzf
      nix-search-tv
    ];
    text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
    excludeShellChecks = [ "SC2016" ];
  };

  zedWrapped = pkgs.writeShellScriptBin "zed" ''
    export PATH="${pkgs.go}/bin:${pkgs.delve}/bin:$PATH"
    exec ${pkgs-unstable.zed-editor}/bin/zed "$@"
  '';

  superfile-nvim = pkgs.vimUtils.buildVimPlugin {
    name = "superfile.nvim";
    src = pkgs.fetchFromGitHub {
      owner = "sonictim";
      repo = "superfile.nvim";
      rev = "c149a5336f40523af98299965ec7969f639e3928";
      hash = "sha256-I3fAw/sCUF3Q2AoZjzfbp03cZ5AWBHfX3Iy8b857Kgg=";
    };
  };

  treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (
    p: with p; [
      vim
      vimdoc
      lua
      java
      javascript
      typescript
      html
      css
      json
      tsx
      markdown
      markdown_inline
      gitignore
      nix
      go
      templ
      starlark
    ]
  );

  nvimPlugins = with pkgs.vimPlugins; [
    conform-nvim
    diffview-nvim
    gitsigns-nvim
    lazygit-nvim
    markview-nvim
    mini-nvim
    neogit
    nvim-dap
    nvim-dap-go
    nvim-dap-ui
    nvim-lspconfig
    nvim-nio
    nvim-tree-lua
    nvim-treesitter
    treesitter
    nvim-treesitter-context
    nvim-treesitter-textobjects
    nvim-ts-autotag
    plenary-nvim
    tokyonight-nvim
    trouble-nvim
    superfile-nvim
  ];

  neovim = pkgs.wrapNeovimUnstable pkgs.neovim-unwrapped {
    wrapRc = false;
    vimAlias = true;
    withNodeJs = false;
    withPython3 = false;
    withRuby = false;
    withPerl = false;
    plugins = nvimPlugins;
  };

  desktopPackages = with pkgs; [
    dmsPackage
    dcalPackage
    librewolf
    pkgs-unstable.firefoxpwa
    pkgs-unstable.ghostty
    kitty
    pkgs-unstable.yazi
    trash-cli
    udisks
    zedWrapped
    xwayland-satellite
    catppuccin-cursors.mochaDark
    matugen
  ];

  commonPackages = with pkgs; [
    stow
    zsh
    zsh-powerlevel10k
    zsh-autosuggestions
    zsh-syntax-highlighting
    zoxide
    fzf
    meslo-lgs-nf
    eza
    bat
    ripgrep
    tree
    lsof
    tmux
    tmuxPlugins.catppuccin
    btop
    pkgs-unstable.lazygit
    ydiff
    pkgs-unstable.ec
    neovim-remote
    k9s
    nix-search-tv
    ns
    pkgs-unstable.pi-coding-agent
    pkgs-unstable.claude-code
    d4s
    monitui
    hangar
    fd
    neovim
    # Neovim language servers / formatters / tools
    pkgs-unstable.gopls
    pkgs-unstable.temurin-bin-25
    pkgs-unstable.delve
    gotools
    nixfmt
    yamlfmt
    deno
    templ
    gotmplfmt
    bash-language-server
    vscode-langservers-extracted
    typescript-language-server
    tailwindcss-language-server
    marksman
    nil
    lua-language-server
    python3Packages.python-lsp-server
    jdt-language-server
    qt6.qtdeclarative
    wl-clipboard
    git
  ];
in
{
  programs.zsh.enable = true;
  programs.dconf.enable = true;

  environment.pathsToLink = [
    "/share/zsh-autosuggestions"
    "/share/fzf"
    "/share/zsh-syntax-highlighting"
    "/share/zsh-powerlevel10k"
    "/share/tmux-plugins"
  ];

  # jdtls runs Gradle imports with the JVM it was started with (JDK 25).
  # Wrapper versions from older Spring Boot projects (e.g. Gradle 7.5.1) fail
  # on JDK 25, so expose a stable JDK 17 path for jdtls to launch Gradle.
  environment.etc."jdk-17".source = pkgs-unstable.temurin-bin-17;

  environment.systemPackages =
    commonPackages
    ++ packages.userPackages
    ++ lib.optionals config.ligero.desktop (desktopPackages ++ packages.desktopUserPackages);

  # Refresh DMS notification settings on switch, as the old HM activation did.
  system.activationScripts.ligeroDmsSettings = ''
    settingsFile="/home/ligero/.config/dms/settings.json"
    if [ -f "$settingsFile" ]; then
      tmp="$(mktemp "$settingsFile.XXXXXX")"
      ${pkgs.jq}/bin/jq --indent 2 '
        .notificationDndAllowCritical = false |
        .soundNewNotification = false
      ' "$settingsFile" > "$tmp"
      chown --reference="$settingsFile" "$tmp"
      mv "$tmp" "$settingsFile"
    fi
  '';
}
