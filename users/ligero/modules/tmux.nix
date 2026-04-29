{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    package = pkgs.tmux;
    mouse = false;
    aggressiveResize = true;
    # shell = "${pkgs.zsh}/bin/zsh";

    plugins = with pkgs; [
      tmuxPlugins.tokyo-night-tmux
    ];

    extraConfig = ''
      # === Terminal settings === #
      set -g default-terminal "tmux-256color"
      set -as terminal-features ",xterm-256color:RGB"
      set -g window-size latest
      
      # === Refresh === #
      bind r source-file ~/.config/tmux/tmux.conf \; display "Config reloaded!"
      
      # === Prefix: Ctrl+a (maps to your ctrl+shift+a leader) ===
      set -g prefix C-a
      unbind C-b
      bind C-a send-prefix
      unbind c

      # === Splits (prefix + h/j/k/l) ===
      # Maps to: ctrl+shift+a>h/j/k/l
      bind h split-window -hb # left
      bind j split-window -v  # down
      bind k split-window -vb # up
      bind l split-window -h  # right
      bind f resize-pane -Z   # zoom toggle

      # === Pane navigation (NO prefix - direct ctrl+hjkl) ===
      # Maps to ctrl+shift+h/j/k/l
      bind -n C-h select-pane -L 
      bind -n C-j select-pane -D 
      bind -n C-k select-pane -U 
      bind -n C-l select-pane -R

      # === Tabs === #
      bind t new-window      # ctrl-shift+a>t -> new tab
      bind p previous-window # ctrl-shift+a>p -> prev tab
      bind n next-window     # ctrl-shift+a>n -> next tab
      bind Left previous-window 
      bind Right next-window 

      # === Close === #
      bind w kill-pane # ctrl+shift+a>x -> close pane
      bind W kill-window # ctrl+shift+a>X -> close window

      # === Quality of life === #
      set -sg escape-time 0         # no delay on Esc (fixes Helix/Vim)
      set -g base-index 1        # tabs start at 1
      setw -g pane-base-index 1  # pane start at 1
      set -g renumber-windows on # renumber tabs when closing

      # === Popup === #
      # Lazygit
      bind-key g display-popup -d '#{pane_current_path}' -w80% -h80% -E lazygit
      # Claude Code -> detach: prefix-d
      bind c run-shell 'CURRENT_DIR="#{pane_current_path}"; SESSION="claude-$(echo "$CURRENT_DIR" | md5sum | cut -c1-8)"; tmux has-session -t "$SESSION" 2>/dev/null || tmux new-session -d -s "$SESSION" -c "$CURRENT_DIR" claude; tmux display-popup -w80% -h80% -E "tmux attach-session -t $SESSION"'
      # Shell
      bind e run-shell 'CURRENT_DIR="#{pane_current_path}"; SESSION="shell-$(echo "$CURRENT_DIR" | md5sum | cut -c1-8)"; tmux has-session -t "$SESSION" 2>/dev/null || tmux new-session -d -s "$SESSION" -c "$CURRENT_DIR"; tmux display-popup -w80% -h80% -E "tmux attach-session -t $SESSION"'
    '';
  };
}
