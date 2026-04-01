{ config, pkgs, ... }:

{
  programs.zsh = {
    sessionVariables = {
      JAVA_HOME = "${pkgs.temurin-bin-17}";
    };
    initContent = ''
      # Auto-start tmux if not already inside a tmux session
      if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
        tmux new-session -s n || tmux attach-session -t n
      fi
    '';
  };
}
