{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    package = pkgs.tmux;
    # mouse = true;
    # shell = "${pkgs.zsh}/bin/zsh";

    plugins = with pkgs; [
      tmuxPlugins.tokyo-night-tmux
    ];

    extraConfig = ''
      # === Terminal settings === #
      set -g default-terminal "tmux-256color"
      set -as terminal-features ",xterm-256color:RGB"
      
      # === Prefix: Ctrl+a (maps to your ctrl+shift+a leader) ===
      set -g prefix C-a
      unbind C-b
      bind C-a send-prefix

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
    '';
  };
}
