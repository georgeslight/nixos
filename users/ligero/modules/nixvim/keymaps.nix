{ ... }:
{
  programs.nixvim = {
    globals.maplocalleader = "  ";
    # ────────── minin.files ──────────
    {
      key = "<leader>e";
      action = "<cmd>lua MiniFiles.open()<cr>";
      mode = "n";
      options.desc = "yazi";
    }

    keymaps = [
      # ────────── space ──────────
      {
        key = "<leader>f";
        action = "<cmd>Pick files<cr>";
        mode = "n";
        options.desc = "Open file picker";
      }
      {
        key = "<leader>F";
        action = "<cmd>lua MiniPick.builtin.files()<cr>";
        mode = "n";
        options.desc = "Open file picker at current working directory";
      }
      # { key = "<leader>e"; action = ""; mode = "n"; options.desc = "Open file explorer in workspace root"; }
      {
        key = "<leader>.";
        action = "<cmd>lua MiniExtra.pickers.explorer({ cwd = vim.fn.expand('%:p:h') })<cr>";
        mode = "n";
        options.desc = "Open file explorer at current buffer's directory";
      }
      {
        key = "<leader>b";
        action = "<cmd>Pick buffers<cr>";
        mode = "n";
        options.desc = "Open buffer picker";
      }
      {
        key = "<leader>j";
        action = "<cmd>lua MiniExtra.pickers.list({ scope = 'jump' })<cr>";
        mode = "n";
        options.desc = "Open jumplist picker";
      }
      {
        key = "<leader>s";
        action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'document_symbol' })<cr>";
        mode = "n";
        options.desc = "Open symbol picker from LSP or syntax information";
      }
      {
        key = "<leader>S";
        action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'workspace_symbol' })<cr>";
        mode = "n";
        options.desc = "Open workspace symbol picker from LSP or syntax information";
      }
      {
        key = "<leader>d";
        action = "<cmd>lua MiniExtra.pickers.diagnostic({ scope = 'current' })<cr>";
        mode = "n";
        options.desc = "Open diagnostic picker";
      }
      {
        key = "<leader>D";
        action = "<cmd>lua MiniExtra.pickers.diagnostic()<cr>";
        mode = "n";
        options.desc = "Open workspace diagnostic picker";
      }
      {
        key = "<leader>g";
        action = "<cmd>lua MiniExtra.pickers.git_hunks()<cr>";
        mode = "n";
        options.desc = "Open changed file picker";
      }
      {
        key = "<leader>a";
        action = "<cmd>lua vim.lsp.buf.code_action()<cr>";
        mode = "n";
        options.desc = "Perform code action";
      }
      {
        key = "<leader>'";
        action = "<cmd>Pick resume<cr>";
        mode = "n";
        options.desc = "Open last picker";
      }
      # { key = "<leader>G"; action = ""; mode = "n"; options.desc = "Debug"; }
      # { key = "<leader>w"; action = ""; mode = "n"; options.desc = "Window"; }
      # { key = "<leader>y"; action = ""; mode = "n"; options.desc = "Yank selections to clipboard"; }
      # { key = "<leader>Y"; action = ""; mode = "n"; options.desc = "Yank main selection to clipboard"; }
      # { key = "<leader>p"; action = ""; mode = "n"; options.desc = "Paste clipboard after selections"; }
      # { key = "<leader>P"; action = ""; mode = "n"; options.desc = "Paste clipboard before selections"; }
      # { key = "<leader>R"; action = ""; mode = "n"; options.desc = "Replace selections by clipboard content"; }
      {
        key = "<leader>/";
        action = "<cmd>Pick grep_live<cr>";
        mode = "n";
        options.desc = "Global search in workspace folder";
      }
      {
        key = "<leader>k";
        action = "<cmd>lua vim.lsp.buf.hover()<cr>";
        mode = "n";
        options.desc = "Show docs for item under cursor";
      }
      {
        key = "<leader>r";
        action = "<cmd>lua vim.lsp.buf.rename()<cr>";
        mode = "n";
        options.desc = "Rename symbol";
      }
      {
        key = "<leader>h";
        action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<cr>";
        mode = "n";
        options.desc = "Select symbol references";
      }
      {
        key = "grr";
        action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<cr>";
        mode = "n";
        options.desc = "Select symbol references";
      }
      # { key = "<leader>c"; action = ""; mode = "n"; options.desc = "Comment/uncomment selections"; }
      # { key = "<leader>C"; action = ""; mode = "n"; options.desc = "Block comment/uncomment selections"; }
      # { key = "<leader>A-c"; action = ""; mode = "n"; options.desc = "Line comment/uncomment selections"; }
      {
        key = "<leader>?";
        action = "<cmd>lua MiniExtra.pickers.commands()<cr>";
        mode = "n";
        options.desc = "Open command palette";
      }
      # ────────── others ──────────
      {
        key = "mm";
        action = "%";
        mode = [
          "n"
          "x"
        ];
        options.desc = "Jump to matching bracket";
      }
      # ────────── yazi ──────────
      {
        key = "<C-y>";
        action = "<cmd>Yazi<cr>";
        mode = "n";
        options.desc = "yazi";
      }
      # ────────── lazygit ──────────
      {
        key = "<C-g>";
        action = "<cmd>LazyGit<cr>";
        mode = "n";
        options.desc = "lazygit";
      }
      # ────────── lsp goto ──────────
      {
        key = "gd";
        action = "<cmd>lua vim.lsp.buf.definition()<cr>";
        mode = "n";
        options.desc = "Go to definition";
      }
      {
        key = "gi";
        action = "<cmd>lua vim.lsp.buf.implementation()<cr>";
        mode = "n";
        options.desc = "Go to implementation";
      }
      {
        key = "gD";
        action = "<cmd>lua vim.lsp.buf.type_definition()<cr>";
        mode = "n";
        options.desc = "Go to type definition";
      }
      # ────────── goto ──────────
      {
        key = "gh";
        action = "0";
        mode = [
          "n"
          "x"
        ];
        options.desc = "Go to line start";
      }
      {
        key = "gl";
        action = "$";
        mode = [
          "n"
          "x"
        ];
        options.desc = "Go to line end";
      }
      {
        key = "gs";
        action = "^";
        mode = [
          "n"
          "x"
        ];
        options.desc = "Go to first non-whitespace";
      }
      {
        key = "ge";
        action = "G";
        mode = [
          "n"
          "x"
        ];
        options.desc = "Go to last line";
      }
      {
        key = "gw";
        action = "<Cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.word_start)<CR>";
        mode = "n";
        options.desc = "Jump to word";
      }
      # ────────── pasting/deleting improvements ──────────
      {
        key = "p";
        action = "\"_dP";
        mode = "x";
        options.desc = "Paste over selection without losing yanked text";
      } # replaces selected text WITHOUT losing what you yanked
      # {
      #   key = "<leader>d";
      #   action = "\"_d";
      #   mode = [
      #     "n"
      #     "v"
      #   ];
      #   options.desc = "Delete without yanking";
      # }
      # ────────── move selection up/down──────────
      {
        key = "J";
        action = ":m '>+1<CR>gv=gv";
        mode = "v";
        options = {
          desc = "moves down up in visual selection";
          remap = true;
        };
      }
      {
        key = "K";
        action = ":m '<-2<CR>gv=gv";
        mode = "v";
        options = {
          desc = "moves lines up in visual selection";
          remap = true;
        };
      }
      # ────────── <C-w> ──────────
      {
        key = "<C-w>c";
        action = ":bd<CR>";
        mode = "n";
        options.desc = "Close the current buffer";
      }
      # ────────── indentation ──────────
      {
        key = "<";
        action = "<gv";
        mode = "v";
        options.desc = "Unindent and keep selection";
      }
      {
        key = ">";
        action = ">gv";
        mode = "v";
        options.desc = "Indent and keep selection";
      }
      # ────────── join lines ──────────
      {
        key = ";";
        action = "mzJ`z";
        mode = [
          "n"
          "v"
        ];
        options.desc = "Join lines without moving cursor";
      }
      # ────────── join lines ──────────
      {
        key = "<leader>s";
        action = ":%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left>";
        mode = [
          "n"
        ];
        options.desc = "Replace word under cursor globaly";
      }

    ];
  };
}
