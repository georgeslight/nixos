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
        # Git
        # "C-g" = [
        #   ":write-all"
        #   ":new"
        #   ":insert-output lazygit"
        #   ":buffer-close!"
        #   ":redraw"
        #   ":reload-all"
        # ];
        "C-g" = [
          ":write-all"
          ":new"
          ":insert-output gitu >/dev/tty"
          ":buffer-close!"
          ":redraw"
          ":reload-all"
        ];
        # Yazi
        "C-y" = [
          ":sh rm -f /tmp/unique-file"
          ":insert-output yazi %{buffer_name} --chooser-file=/tmp/unique-file"
          ":open %sh{cat /tmp/unique-file}"
          ":redraw"
        ];
        x = "select_line_below";
        X = "select_line_above";
        C-w = {
          c = ":buffer-close";
        };
        C-l = "jump_view_right";
        C-h = "jump_view_left";
        C-j = "jump_view_left";
        C-k = "jump_view_up";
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
