{ ... }:
{
  programs.nixvim = {
    globals.maplocalleader = "  ";

    keymaps = [
      # ────────── telescope ──────────
      { key = "<leader>f"; action = "<cmd>Telescope find_files<cr>"; mode = "n"; options.desc = "Find files"; }
      { key = "<leader>."; action = "<cmd>lua require('telescope.builtin').find_files({ cwd = vim.fn.expand('%:p:h') })<cr>"; mode = "n"; options.desc = "Find files (buffer dir)"; }
      # { key = "<leader>fg"; action = "<cmd>Telescope live_grep<cr>";  mode = "n"; options.desc = "Live grep"; }
      { key = "<leader>b"; action = "<cmd>Telescope buffers<cr>";    mode = "n"; options.desc = "Find buffers"; }
      { key = "<leader>h"; action = "<cmd>Telescope help_tags<cr>";  mode = "n"; options.desc = "Help tags"; }
      { key = "<leader>/";  action = "<cmd>Telescope live_grep<cr>";  mode = "n"; options.desc = "Global search"; }
      # { key = "<leader>b";  action = "<cmd>Telescope buffers<cr>";    mode = "n"; options.desc = "Buffer picker"; }
      { key = "<leader>j";  action = "<cmd>Telescope jumplist<cr>";   mode = "n"; options.desc = "Jumplist picker"; }
      { key = "<leader>D";  action = "<cmd>Telescope diagnostics<cr>";         mode = "n"; options.desc = "Workspace diagnostics"; }
      { key = "<leader>d";  action = "<cmd>Telescope diagnostics bufnr=0<cr>"; mode = "n"; options.desc = "Buffer diagnostics"; }
      # ────────── neo-tree ──────────
      { key = "<leader>e"; action = "<cmd>Neotree toggle<cr>"; mode = "n"; options.desc = "Toggle file explorer"; }
      # ────────── yazi ──────────
      { key = "<C-y>"; action = "<cmd>Yazi<cr>"; mode = "n"; options.desc = "yazi"; }
      # ────────── lazygit ──────────
      { key = "<C-g>"; action = "<cmd>LazyGit<cr>"; mode = "n"; options.desc = "lazygit"; }
      # ────────── goto ──────────
      { key = "gh"; action = "0"; mode = [ "n" "x" ]; options.desc = "Go to line start"; }
      { key = "gl"; action = "$"; mode = [ "n" "x" ]; options.desc = "Go to line end"; }
      { key = "gs"; action = "^"; mode = [ "n" "x" ]; options.desc = "Go to first non-whitespace"; }
      { key = "ge"; action = "G"; mode = [ "n" "x" ]; options.desc = "Go to last line"; }
      { key = "gw"; action = "<Cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.word_start)<CR>"; mode = "n"; options.desc = "Jump to word"; }
      { key = "mm"; action = "%"; mode = [ "n" "x" ]; options.desc = "Jump to matching bracket"; }
      # ────────── DAP ──────────
      { key = "<leader>Gb"; action = "<Cmd>DapToggleBreakpoint<CR>"; mode = "n"; options.desc = "Toggle breakpoint"; }
      { key = "<leader>Gc"; action = "<Cmd>DapContinue<CR>";         mode = "n"; options.desc = "Continue / start"; }
      { key = "<leader>Go"; action = "<Cmd>DapStepOver<CR>";         mode = "n"; options.desc = "Step over"; }
      { key = "<leader>Gi"; action = "<Cmd>DapStepInto<CR>";         mode = "n"; options.desc = "Step into"; }
      { key = "<leader>Gu"; action = "<Cmd>DapStepOut<CR>";          mode = "n"; options.desc = "Step out"; }
      { key = "<leader>Gt"; action = "<Cmd>DapTerminate<CR>";        mode = "n"; options.desc = "Terminate"; }
      { key = "<leader>Gr"; action = "<Cmd>lua require('dap').repl.toggle()<CR>";    mode = "n"; options.desc = "Toggle REPL"; }
      { key = "<leader>GT"; action = "<Cmd>lua require('dap-go').debug_test()<CR>";  mode = "n"; options.desc = "Debug nearest test (Go)"; }
      # ────────── clipboard ──────────
      { key = "<leader>y"; action = "\"+y"; mode = [ "n" "x" ]; options.desc = "Yank to clipboard"; }
      # ────────── insert escape ──────────
      { key = "jk"; action = "<esc>"; mode = "i"; options.desc = "esc"; }
      # ────────── search ──────────
      { key = "<Esc>"; action = "<cmd>nohlsearch<CR>"; mode = "n"; options.desc = "Remove search highlights"; }
      # ────────── terminal ──────────
      { key = "<Esc><Esc>"; action = "<C-\\><C-n>"; mode = "t"; options.desc = "Exit terminal mode"; }
      # ────────── windows ──────────
      { key = "<C-h>"; action = "<C-w><C-h>"; mode = "n"; options.desc = "Move focus left"; }
      { key = "<C-l>"; action = "<C-w><C-l>"; mode = "n"; options.desc = "Move focus right"; }
      { key = "<C-j>"; action = "<C-w><C-j>"; mode = "n"; options.desc = "Move focus down"; }
      { key = "<C-k>"; action = "<C-w><C-k>"; mode = "n"; options.desc = "Move focus up"; }
      { key = "<leader>wv"; action = ":vsplit<cr>"; mode = "n"; options.desc = "Split vertical"; }
      { key = "<leader>wh"; action = ":split<cr>";  mode = "n"; options.desc = "Split horizontal"; }
      # ────────── indent ──────────
      { key = "<"; action = "<gv"; mode = "v"; options.desc = "Indent left"; }
      { key = ">"; action = ">gv"; mode = "v"; options.desc = "Indent right"; }
      # ────────── markdown preview ──────────
      { key = "<C-w>p"; action = "<cmd>Markview splitToggle<CR>"; mode = "n"; options.desc = "Split vertical a markdown preview of current buffer"; }
    ];
  };
}
