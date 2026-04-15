{ config, pkfs, ... }:

{
  programs.helix = {
    settings = {
      theme = "tokyonight";

      editor = {
        line-number = "relative";
        cursorline = true; # Number of lines of padding around the edge of the screen when scrolling
        mouse = false;
        color-modes = true;
        bufferline = "multiple"; # Renders a line at the top of the editor displaying open buffers. Can be always, never or multiple (only shown if more than one buffer is in use)
        scrolloff = 100; # Number of lines of padding around the edge of the screen when scrolling
        auto-completion = true; # Enable automatic pop up of auto-completionauto-completion

        lsp = {
          display-inlay-hints = true;
          auto-signature-help = false; # Enable automatic popup of signature help (parameter hints)
          display-messages = true; # Display LSP window/showMessage messages below statusline
          goto-reference-include-declaration = false; # Include declaration in the goto references popup
        };

        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };

        file-picker = {
          hidden = false; # Enables reading .ignore files
        };

        inline-diagnostics = {
          cursor-line = "hint";
        };

        indent-guides = {
          render = true;
          character = "▏"; # Literal character to use for rendering the indent guide
          skip-levels = 1; # Number of indent levels to skip
        };

        # Testing
        # statusline = {
        #   left = [
        #     "mode"
        #     "spinner"
        #     "version-control"
        #     "file-name"
        #   ];
        # };
      };

      keys.normal = {
        # Lazygit with tmux
        # "C-g" = [
        #   ":sh tmux popup -d \"#{pane_current_path}\" -xC -yC -w80%% -h80%% -E lazygit"
        # ];
        "C-g" = [
          ":write-all"
          ":new"
          ":insert-output lazygit"
          ":buffer-close!"
          ":redraw"
          ":reload-all"
        ];
        # Yazi
        "C-y" = [
          ":sh rm -f /tmp/unique-file"
          ":insert-output yazi %{buffer_name} --chooser-file=/tmp/unique-file"
          '':insert-output echo "\x1b[?1049h\x1b[?2004h" > /dev/tty''
          ":open %sh{cat /tmp/unique-file}"
          ":redraw"
          ":set mouse false"
          ":set mouse true"
        ];
        # Tmux
        ## Shell
        "C-p" = [
          ":sh session_name=\"popup_$(echo '#{pane_current_path}' | md5sum | cut -c1-8)\"; if tmux has-session -t \"$session_name\" 2>/dev/null; then tmux popup -d \"#{pane_current_path}\" -xC -yC -w80%% -h80%% \"tmux attach -t $session_name\"; else tmux popup -d \"#{pane_current_path}\" -xC -yC -w80%% -h80%% \"tmux new-session -s $session_name -c '#{pane_current_path}'\"; fi"
        ];
        # Tig blame (via zellij pane)
        "C-b" = ":sh zellij run -d down -- tig blame %{buffer_name}";

        space = {
          o = "file_picker_in_current_buffer_directory";
        };
        x = "select_line_below";
        X = "select_line_above";

        C-w = {
          c = ":buffer-close";
        };
      };

      keys.insert = {
        j.k = "normal_mode";
        "C-l" = "move_next_long_word_start";
        "C-h" = "move_prev_long_word_start";
        "C-j" = "move_line_down";
        "C-k" = "move_line_up";
        "C-o" = "open_below";
      };
    };
  };
}
