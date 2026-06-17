{ ... }:
{
  programs.nixvim.keymaps = [
    # disable space in n/v (leader is space)
    {
      key = "<Space>";
      action = "<Nop>";
      mode = [
        "n"
        "v"
      ];
    }
    # ────────── space ──────────
    {
      key = "<leader>f";
      action = "<cmd>Pick files<cr>";
      mode = "n";
      options.desc = "Open file picker";
    }
    # normal mode escape
    {
      key = "jk";
      action = "<Esc>";
      mode = "i";
      options.silent = true;
    }
    #   # mini.pick
    #   { key = "<leader>f"; action.__raw = "function() require('mini.pick').builtin.files() end";     mode = "n"; }
    #   { key = "<leader>b"; action.__raw = "function() require('mini.pick').builtin.buffers() end";   mode = "n"; }
    #   { key = "<leader>/"; action.__raw = "function() require('mini.pick').builtin.grep_live() end"; mode = "n"; }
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
      key = "<leader>y";
      action = "<cmd>Yazi<cr>";
      mode = "n";
      options.desc = "yazi";
    }
    # ────────── minin.files ──────────
    {
      key = "<leader>e";
      action = "<cmd>lua MiniFiles.open()<cr>";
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
    # split navigation
    {
      key = "<C-h>";
      action = "<C-w>h";
      mode = "n";
      options.silent = true;
    }
    {
      key = "<C-l>";
      action = "<C-w>l";
      mode = "n";
      options.silent = true;
    }
    {
      key = "<C-j>";
      action = "<C-w>j";
      mode = "n";
      options.silent = true;
    }
    {
      key = "<C-k>";
      action = "<C-w>k";
      mode = "n";
      options.silent = true;
    }
    # split resize
    {
      key = "<C-Right>";
      action = "5<C-w>>";
      mode = "n";
      options.silent = true;
    }
    {
      key = "<C-Left>";
      action = "5<C-w><";
      mode = "n";
      options.silent = true;
    }
    {
      key = "<C-Up>";
      action = "2<C-w>+";
      mode = "n";
      options.silent = true;
    }
    {
      key = "<C-Down>";
      action = "2<C-w>-";
      mode = "n";
      options.silent = true;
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
    # comment toggle (mini.comment)
    {
      key = "<C-c>";
      action = "gcc";
      mode = "n";
      options.remap = true;
    }
    {
      key = "<C-c>";
      action = "gc";
      mode = "v";
      options.remap = true;
    }

    # buffer navigation
    {
      key = "gn";
      action = "<cmd>bnext<CR>";
      mode = "n";
    }
    {
      key = "gp";
      action = "<cmd>bprevious<CR>";
      mode = "n";
    }

    # clear search highlight
    {
      key = "<Esc>";
      action = "<cmd>nohlsearch<CR>";
      mode = "n";
    }

  ];
  # };
  #   # yazi
  #   { key = "<leader>y"; action = "<cmd>Yazi<CR>"; mode = [ "n" "v" ]; options.desc = "Yazi"; }
  # ];

  # programs.nixvim.extraConfigLua = ''
  #   -- terminal toggle
  #   local term_buf = nil
  #   local term_win = nil

  #   vim.keymap.set('n', '<C-w>n', function()
  #     if term_win and vim.api.nvim_win_is_valid(term_win) then
  #       vim.api.nvim_win_close(term_win, true)
  #       term_win = nil
  #       return
  #     end

  #     vim.cmd('split')
  #     vim.cmd('resize 10')

  #     if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
  #       vim.api.nvim_win_set_buf(0, term_buf)
  #     else
  #       vim.cmd('terminal')
  #       term_buf = vim.api.nvim_get_current_buf()
  #     end

  #     term_win = vim.api.nvim_get_current_win()
  #   end)

  #   vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { silent = true })

  #   -- lsp keymaps
  #   vim.api.nvim_create_autocmd('LspAttach', {
  #     callback = function(args)
  #       local opts = { buffer = args.buf }
  #       vim.keymap.set('n', 'K',           vim.lsp.buf.hover,           opts)
  #       vim.keymap.set('n', 'gd',          vim.lsp.buf.definition,      opts)
  #       vim.keymap.set('n', 'gD',          vim.lsp.buf.declaration,     opts)
  #       vim.keymap.set('n', 'gi',          vim.lsp.buf.implementation,  opts)
  #       vim.keymap.set('n', 'gr',          vim.lsp.buf.references,      opts)
  #       vim.keymap.set('n', 'gt',          vim.lsp.buf.type_definition, opts)
  #       vim.keymap.set('n', '<leader>rn',  vim.lsp.buf.rename,          opts)
  #       vim.keymap.set('n', '<leader>ca',  vim.lsp.buf.code_action,     opts)
  #       vim.keymap.set('n', '<leader>k',   vim.lsp.buf.signature_help,  opts)
  #     end,
  #   })

  # '';
}
