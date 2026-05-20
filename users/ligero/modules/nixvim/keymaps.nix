{ pkgs, ... }:

{
  programs.nixvim = {
    globals = {
      mapleader = " ";
      maplocalleader = "  ";
    };

    keymaps = [
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<CR>";
        options = {
          desc = "Remove search highlights";
        };
      }
      # Exit Vim's terminal mode
      {
        mode = "t";
        key = "<Esc><Esc>";
        action = "<C-\\><C-n>";
        options = {
          desc = "Exit terminal mode";
        };
      }
      # Better window navigation
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w><C-h>";
        options = {
          desc = "Move focus to the left window";
        };
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w><C-l>";
        options = {
          desc = "Move focus to the right window";
        };
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w><C-j>";
        options = {
          desc = "Move focus to the lower window";
        };
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w><C-k>";
        options = {
          desc = "Move focus to the upper window";
        };
      }
      # Easily split windows
      {
        mode = "n";
        key = "<leader>wv";
        action = ":vsplit<cr>";
        options = {
          desc = "[W]indow Split [V]ertical";
        };
      }
      {
        mode = "n";
        key = "<leader>wh";
        action = ":split<cr>";
        options = {
          desc = "[W]indow Split [H]orizontal";
        };
      }
      # Stay in indent mode
      {
        mode = "v";
        key = "<";
        action = "<gv";
        options = {
          desc = "Indent left in visual mode";
        };
      }
      {
        mode = "v";
        key = ">";
        action = ">gv";
        options = {
          desc = "Indent right in visual mode";
        };
      }
    ];
  };
}
