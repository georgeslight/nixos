{ ... }:
{
  programs.nixvim.keymaps = [

    # ────────── escape ──────────
    { key = "jk";    action = "<Esc>";        mode = "i"; options.silent = true; }
    { key = "<Esc>"; action = "<C-\\><C-n>"; mode = "t"; options.silent = true; }

    # ────────── picker ──────────
    { key = "<leader>f";  action = "<cmd>Pick files<cr>";                                                      mode = "n"; options.desc = "Files"; }
    { key = "<leader>F";  action = "<cmd>lua MiniPick.builtin.files()<cr>";                                    mode = "n"; options.desc = "Files (cwd)"; }
    { key = "<leader>b";  action = "<cmd>Pick buffers<cr>";                                                    mode = "n"; options.desc = "Buffers"; }
    { key = "<leader>/";  action = "<cmd>Pick grep_live<cr>";                                                  mode = "n"; options.desc = "Grep"; }
    { key = "<leader>'";  action = "<cmd>Pick resume<cr>";                                                     mode = "n"; options.desc = "Resume picker"; }
    { key = "<leader>j";  action = "<cmd>lua MiniExtra.pickers.list({ scope = 'jump' })<cr>";                  mode = "n"; options.desc = "Jumplist"; }
    { key = "<leader>s";  action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'document_symbol' })<cr>";        mode = "n"; options.desc = "Symbols"; }
    { key = "<leader>S";  action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'workspace_symbol' })<cr>";       mode = "n"; options.desc = "Workspace symbols"; }
    { key = "<leader>d";  action = "<cmd>lua MiniExtra.pickers.diagnostic({ scope = 'current' })<cr>";         mode = "n"; options.desc = "Diagnostics"; }
    { key = "<leader>D";  action = "<cmd>lua MiniExtra.pickers.diagnostic()<cr>";                              mode = "n"; options.desc = "Workspace diagnostics"; }
    # { key = "<leader>g";  action = "<cmd>lua MiniExtra.pickers.git_hunks()<cr>";                               mode = "n"; options.desc = "Git hunks"; }
    { key = "<leader>?";  action = "<cmd>lua MiniExtra.pickers.commands()<cr>";                                mode = "n"; options.desc = "Commands"; }
    { key = "<leader>.";  action = "<cmd>lua MiniExtra.pickers.explorer({ cwd = vim.fn.expand('%:p:h') })<cr>"; mode = "n"; options.desc = "Explorer (buffer dir)"; }

    # ────────── lsp ──────────
    { key = "<leader>k";          action = "<cmd>lua vim.lsp.buf.hover()<cr>";                                         mode = "n"; options.desc = "Hover docs"; }
    { key = "<leader>K";  action = "<cmd>lua vim.lsp.buf.signature_help()<cr>";                                mode = "n"; options.desc = "Signature help"; }
    { key = "<leader>rn"; action = "<cmd>lua vim.lsp.buf.rename()<cr>";                                        mode = "n"; options.desc = "Rename symbol"; }
    { key = "<leader>ca"; action = "<cmd>lua vim.lsp.buf.code_action()<cr>";                                   mode = "n"; options.desc = "Code action"; }
    { key = "gd";         action = "<cmd>lua vim.lsp.buf.definition()<cr>";                                    mode = "n"; options.desc = "Go to definition"; }
    { key = "gD";         action = "<cmd>lua vim.lsp.buf.declaration()<cr>";                                   mode = "n"; options.desc = "Go to declaration"; }
    { key = "gi";         action = "<cmd>lua vim.lsp.buf.implementation()<cr>";                                mode = "n"; options.desc = "Go to implementation"; }
    { key = "gt";         action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'type_definition' })<cr>";       mode = "n"; options.desc = "Go to type definition"; }
    { key = "gr";         action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<cr>";             mode = "n"; options.desc = "References"; options.nowait = true; }

    # ────────── goto (motion) ──────────
    { key = "gh"; action = "0";                                                                                mode = [ "n" "x" ]; options.desc = "Line start"; }
    { key = "gl"; action = "$";                                                                                mode = [ "n" "x" ]; options.desc = "Line end"; }
    { key = "gs"; action = "^";                                                                                mode = [ "n" "x" ]; options.desc = "First non-whitespace"; }
    { key = "ge"; action = "G";                                                                                mode = [ "n" "x" ]; options.desc = "Last line"; }
    { key = "gw"; action = "<Cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.word_start)<CR>";                mode = "n";         options.desc = "Jump to word"; }
    { key = "mm"; action = "%";                                                                                mode = [ "n" "x" ]; options.desc = "Matching bracket"; }
    { key = "gn"; action = "<cmd>bnext<CR>";                                                                   mode = "n";         options.desc = "Next buffer"; }
    { key = "gp"; action = "<cmd>bprevious<CR>";                                                               mode = "n";         options.desc = "Prev buffer"; }

    # ────────── goto next/prev (treesitter) ──────────
    { key = "]f"; action.__raw = "function() MiniAi.move_cursor('left', 'a', 'f', { search_method = 'next' }) end"; mode = [ "n" "x" ]; options.desc = "Next function"; }
    { key = "[f"; action.__raw = "function() MiniAi.move_cursor('left', 'a', 'f', { search_method = 'prev' }) end"; mode = [ "n" "x" ]; options.desc = "Prev function"; }
    { key = "]a"; action.__raw = "function() MiniAi.move_cursor('left', 'i', 'a', { search_method = 'next' }) end"; mode = [ "n" "x" ]; options.desc = "Next parameter"; }
    { key = "[a"; action.__raw = "function() MiniAi.move_cursor('left', 'i', 'a', { search_method = 'prev' }) end"; mode = [ "n" "x" ]; options.desc = "Prev parameter"; }

    # ────────── windows ──────────
    { key = "<C-h>";     action = "<C-w>h"; mode = "n"; options.silent = true; }
    { key = "<C-l>";     action = "<C-w>l"; mode = "n"; options.silent = true; }
    { key = "<C-j>";     action = "<C-w>j"; mode = "n"; options.silent = true; }
    { key = "<C-k>";     action = "<C-w>k"; mode = "n"; options.silent = true; }
    { key = "<A-h>"; action = "<C-\\><C-n><C-w>h"; mode = "t"; options.silent = true; }
    { key = "<A-l>"; action = "<C-\\><C-n><C-w>l"; mode = "t"; options.silent = true; }
    { key = "<A-j>"; action = "<C-\\><C-n><C-w>j"; mode = "t"; options.silent = true; }
    { key = "<A-k>"; action = "<C-\\><C-n><C-w>k"; mode = "t"; options.silent = true; }
    { key = "<C-Right>"; action = "5<C-w>>"; mode = "n"; options.silent = true; }
    { key = "<C-Left>";  action = "5<C-w><"; mode = "n"; options.silent = true; }
    { key = "<C-Up>";    action = "2<C-w>+"; mode = "n"; options.silent = true; }
    { key = "<C-Down>";  action = "2<C-w>-"; mode = "n"; options.silent = true; }
    { key = "<C-w>c";    action = ":bd<CR>";  mode = "n"; options.desc = "Close buffer"; }
    { key = "<C-w>p"; action = "<cmd>Markview splitToggle<CR>"; mode = "n"; options.desc = "Split vertical a markdown preview of current buffer"; }
    { key = "<C-w>d"; action.__raw = "function() MiniDiff.toggle_overlay() end"; mode = "n"; options.desc = "Toggle diff overlay"; }
    { key = "<C-w>t"; action.__raw = "function() vim.cmd(math.floor(vim.o.columns / 3) .. 'vsplit | terminal') end"; mode = "n"; options.desc = "Terminal (cwd)"; }

    # ────────── undo/redo (helix-style) ──────────
    { key = "u"; action = "<cmd>undo<cr>"; mode = "n"; options = { desc = "Undo"; noremap = true; silent = true; }; }
    { key = "U"; action = "<cmd>redo<cr>"; mode = "n"; options = { desc = "Redo"; noremap = true; silent = true; }; }

    # ────────── editing ──────────
    { key = "c";         action = "\"_c";          mode = [ "n" "x" ]; options.desc = "Change without yanking"; }
    { key = "C";         action = "\"_C";          mode = [ "n" "x" ]; options.desc = "Change to EOL without yanking"; }
    { key = "p";         action = "\"_dP";         mode = "x"; options.desc = "Paste without losing yank"; }
    { key = "<leader>p"; action = "\"_diw\"0P";    mode = "n"; options.desc = "Paste replace word"; }
    { key = "J";    action = ":m '>+1<CR>gv=gv"; mode = "v"; options = { desc = "Move selection down"; remap = true; }; }
    { key = "K";    action = ":m '<-2<CR>gv=gv"; mode = "v"; options = { desc = "Move selection up";   remap = true; }; }
    { key = "<";    action = "<gv"; mode = "v"; options.desc = "Unindent"; }
    { key = ">";    action = ">gv"; mode = "v"; options.desc = "Indent"; }
    { key = ";";    action = "mzJ`z"; mode = [ "n" "v" ]; options.desc = "Join lines"; }
    { key = "<C-c>"; action = "gcc"; mode = "n"; options.remap = true; }
    { key = "<C-c>"; action = "gc";  mode = "v"; options.remap = true; }
    { key = "<Esc>"; action = "<cmd>nohlsearch<CR>"; mode = "n"; }

    # ────────── tools ──────────
    { key = "<leader>e"; action = "<cmd>NvimTreeToggle<cr>"; mode = "n"; options.desc = "File explorer"; }
    { key = "<leader>y"; action = "<cmd>lua require('superfile').open()<cr>"; mode = "n"; options.desc = "Superfile"; }
    { key = "<C-g>";     action = "<cmd>LazyGit<cr>";              mode = "n"; options.desc = "Lazygit"; }
    { key = "<leader>g";     action = "<cmd>Neogit<cr>";               mode = "n"; options.desc = "Neogit"; }

    # ────────── git blame (gitsigns) ──────────
    { key = "<leader>gb"; action = "<cmd>Gitsigns toggle_current_line_blame<cr>"; mode = "n"; options.desc = "Toggle inline blame"; }
    { key = "<leader>gB"; action.__raw = "function() require('gitsigns').blame_line({ full = true }) end"; mode = "n"; options.desc = "Blame line (full commit)"; }
    { key = "<leader>gA"; action = "<cmd>Gitsigns blame<cr>"; mode = "n"; options.desc = "Annotate file (blame split)"; }

    # ────────── diffview ──────────
    { key = "<leader>Go"; action = "<cmd>DiffviewOpen<cr>";          mode = "n"; options.desc = "Diffview open"; }
    { key = "<leader>Gq"; action = "<cmd>DiffviewClose<cr>";         mode = "n"; options.desc = "Diffview close"; }
    { key = "<leader>Gh"; action = "<cmd>DiffviewFileHistory %<cr>"; mode = "n"; options.desc = "File history (current)"; }
    { key = "<leader>GH"; action = "<cmd>DiffviewFileHistory<cr>";   mode = "n"; options.desc = "File history (all)"; }
    { key = "<leader>Gt"; action = "<cmd>DiffviewToggleFiles<cr>";   mode = "n"; options.desc = "Toggle file panel"; }
    { key = "<leader>Gr"; action = "<cmd>DiffviewRefresh<cr>";       mode = "n"; options.desc = "Diffview refresh"; }

    # ────────── dap ──────────
    { key = "<leader>@c"; action.__raw = "function() require('dap').continue() end";                                                          mode = "n"; options.desc = "DAP continue/start"; }
    { key = "<leader>@b"; action.__raw = "function() require('dap').toggle_breakpoint() end";                                                mode = "n"; options.desc = "DAP toggle breakpoint"; }
    { key = "<leader>@B"; action.__raw = "function() require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: ')) end";             mode = "n"; options.desc = "DAP conditional breakpoint"; }
    { key = "<leader>@o"; action.__raw = "function() require('dap').step_over() end";                                                        mode = "n"; options.desc = "DAP step over"; }
    { key = "<leader>@i"; action.__raw = "function() require('dap').step_into() end";                                                        mode = "n"; options.desc = "DAP step into"; }
    { key = "<leader>@O"; action.__raw = "function() require('dap').step_out() end";                                                         mode = "n"; options.desc = "DAP step out"; }
    { key = "<leader>@r"; action.__raw = "function() require('dap').restart() end";                                                          mode = "n"; options.desc = "DAP restart"; }
    { key = "<leader>@t"; action.__raw = "function() require('dap').terminate() end";                                                        mode = "n"; options.desc = "DAP terminate"; }
    { key = "<leader>@u"; action.__raw = "function() require('dapui').toggle() end";                                                         mode = "n"; options.desc = "DAP UI toggle"; }
    { key = "<leader>@h"; action.__raw = "function() require('dap.ui.widgets').hover() end";                                                 mode = "n"; options.desc = "DAP hover"; }
    { key = "<leader>@x"; action.__raw = "function() require('dap').clear_breakpoints() end";                                                mode = "n"; options.desc = "DAP clear breakpoints"; }
    { key = "<leader>@l"; action.__raw = "function() require('dap').run_last() end";                                                         mode = "n"; options.desc = "DAP run last"; }
  ];
}
