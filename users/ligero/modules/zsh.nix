{
  config,
  pkgs,
  ...
}:

{
  programs.zsh = {
    enable = true;

    # Add Powerlevel10k theme
    initContent = ''
      # Go binaries
      export PATH="$HOME/go/bin:$PATH"
      # Load p10k theme
      source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
      # Disable p10k configuration wizard
      typeset -g POWERLEVEL9K_DISABLE_CONFIGURATION_WIZARD=true
      # Load p10k config if it exists
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      # Keybindings
      bindkey '^[[1;5C' forward-word             # Ctrl+Right Arrow
      bindkey '^[[1;5D' backward-word            # Ctrl+Left Arrow
      # bindkey '^H'      kill-word                # Ctrl+Delete
      # bindkey '^?'      delete-char              # Delete
      # bindkey '^[[3;5~' backward-kill-word       # Ctrl+Backspace
      # bindkey '^[[3~'   backward-delete-char     # Backspace
    '';

    history = {
      size = 5000; # Number of history lines to keep
      path = "${config.home.homeDirectory}/.zsh_history";
      append = true; # If set, zsh sessions will append their history list to the history file, rather than replace it
      findNoDups = true; # Do not display a line previously found in the history file
      ignoreAllDups = true; # If a new command line being added to the history list duplicates an older one, the older command is removed from the list (even if it is not the previous event)
      ignoreSpace = true; # Do not enter command lines into the history list if the first character is a space
      share = true; # Share command history between zsh sessions
      saveNoDups = true; # Do not write duplicate entries into the history file
      ignoreDups = true; # Do not enter command lines into the history list if they are duplicates of the previous event
      expireDuplicatesFirst = true;
    };
    syntaxHighlighting.enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;

    shellAliases = {
      ls = "eza --long --color=always --icons=always";
      cat = "bat --paging=never";
      cd = "z";
      # ld = "lazydocker";
      lg = "lazygit";
      TODO = "rg -p TODO | bat";
      ihx = "hx $(fzf --preview='bat --color=always {}')";
      y = "yazi";
      ".." = "cd ..";
    };
  };

  home.packages = with pkgs; [
    zoxide
    fzf
    zsh-powerlevel10k
    meslo-lgs-nf # Meslo Nerd Font patched for Powerlevel10k
    eza
    bat
    ripgrep
    tree
    lsof
  ];

  programs.bat = {
    enable = true;
    config.theme = "tokyonight_night";
    themes = {
      tokyonight_night = {
        src = pkgs.fetchFromGitHub {
          owner = "folke";
          repo = "tokyonight.nvim";
          rev = "v4.14.1";
          sha256 = "sha256-kQsV0x8/ycFp3+S6YKyiKFsAG5taOdQmx/dMuDqGyEQ=";
        };
        file = "extras/sublime/tokyonight_night.tmTheme";
      };
    };
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [
      "--highlight-line"
      "--info=inline-right"
      "--ansi"
      "--layout=reverse"
      "--border=none"
    ];
    colors = {
      "bg+" = "#2d3f76";
      "bg" = "#1e2030";
      "border" = "#589ed7";
      "fg" = "#c8d3f5";
      "gutter" = "#1e2030";
      "header" = "#ff966c";
      "hl+" = "#65bcff";
      "hl" = "#65bcff";
      "info" = "#545c7e";
      "marker" = "#ff007c";
      "pointer" = "#ff007c";
      "prompt" = "#65bcff";
      "query" = "#c8d3f5:regular";
      "scrollbar" = "#589ed7";
      "separator" = "#ff966c";
      "spinner" = "#ff007c";
    };
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };
}
