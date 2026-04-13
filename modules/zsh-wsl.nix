{ config, pkgs, ... }:

{
  programs.zsh = {
    sessionVariables = {
      JAVA_HOME = "${pkgs.temurin-bin-17}";
    };
    # initContent = ''
    #   # Auto-start tmux if not already inside a tmux session
    #   if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
    #     if tmux has-session -t n 2>dev/null; then
    #       # Session exists - check if it's already attached
    #       if tmux list-clients -t 2>dev/null | rg -q .; then
    #         # Session is in use -> do not start tmux 
    #         :
    #       else
    #         # Session exists but unnattached -> attach
    #         tmux attach-session -t n
    #       fi
    #     else
    #       # No session named n -> create it
    #       tmux new-session -s n
    #     fi
    #   fi
    # '';
  };
}
