{ lib, pkgs, ... }:
{
  programs.nvf.settings.vim.luaConfigRC.userCommands = ''
    vim.api.nvim_create_user_command('Fmt', function() require('conform').format() end, {})
    vim.cmd('cabbrev fmt Fmt')
  '';

  programs.nvf.settings.vim.mini.clue = {
    setupOpts = {
      window.delay = 0;
      triggers = [
        # Leader
        { mode = "n"; keys = "<Leader>"; }
        { mode = "x"; keys = "<Leader>"; }
        # g prefix (align, comment, splitjoin, basics, diff)
        { mode = "n"; keys = "g"; }
        { mode = "x"; keys = "g"; }
        # mini.surround
        { mode = "n"; keys = "s"; }
        { mode = "x"; keys = "s"; }
        # mini.bracketed
        { mode = "n"; keys = "["; }
        { mode = "n"; keys = "]"; }
        # mini.basics toggles
        { mode = "n"; keys = "\\"; }
        # Built-ins
        { mode = "n"; keys = "'"; }
        { mode = "n"; keys = "`"; }
        { mode = "n"; keys = "\""; }
        { mode = "n"; keys = "<C-w>"; }
        { mode = "n"; keys = "z"; }
        { mode = "x"; keys = "z"; }
      ];
      clues = [
        # ── Leader groups ──────────────────────────────────────────
        { mode = "n"; keys = "<Leader>b"; desc = "+Buffer"; }
        { mode = "n"; keys = "<Leader>e"; desc = "+Explore/Edit"; }
        { mode = "n"; keys = "<Leader>f"; desc = "+Find"; }
        { mode = "n"; keys = "<Leader>g"; desc = "+Git"; }
        { mode = "n"; keys = "<Leader>l"; desc = "+Language"; }
        { mode = "n"; keys = "<Leader>m"; desc = "+Map"; }
        { mode = "n"; keys = "<Leader>o"; desc = "+Other"; }
        { mode = "n"; keys = "<Leader>s"; desc = "+Session"; }
        { mode = "n"; keys = "<Leader>t"; desc = "+Terminal"; }
        { mode = "n"; keys = "<Leader>v"; desc = "+Visits"; }
        { mode = "x"; keys = "<Leader>g"; desc = "+Git"; }
        { mode = "x"; keys = "<Leader>l"; desc = "+Language"; }
        { mode = "n"; keys = "<Leader>y"; desc = "Yank to clipboard"; }
        { mode = "x"; keys = "<Leader>y"; desc = "Yank to clipboard"; }
        # ── mini.surround ──────────────────────────────────────────
        { mode = "n"; keys = "sa"; desc = "Add surrounding"; }
        { mode = "n"; keys = "sd"; desc = "Delete surrounding"; }
        { mode = "n"; keys = "sr"; desc = "Replace surrounding"; }
        { mode = "n"; keys = "sf"; desc = "Find surrounding (right)"; }
        { mode = "n"; keys = "sF"; desc = "Find surrounding (left)"; }
        { mode = "n"; keys = "sh"; desc = "Highlight surrounding"; }
        { mode = "n"; keys = "sn"; desc = "Update surrounding count"; }
        # ── mini.jump2d ────────────────────────────────────────────
        { mode = "n"; keys = "gw"; desc = "Jump to word"; }
        # ── mini.basics (g prefix) ─────────────────────────────────
        { mode = "n"; keys = "go"; desc = "Add empty line below"; }
        { mode = "n"; keys = "gO"; desc = "Add empty line above"; }
        { mode = "n"; keys = "gy"; desc = "Yank to system clipboard"; }
        { mode = "x"; keys = "gy"; desc = "Yank to system clipboard"; }
        { mode = "n"; keys = "gp"; desc = "Paste from system clipboard"; }
        { mode = "x"; keys = "gp"; desc = "Paste from system clipboard"; }
        { mode = "n"; keys = "gV"; desc = "Select last changed text"; }
        { mode = "n"; keys = "g."; desc = "Repeat change on line"; }
        # ── mini.basics (\ toggles) ────────────────────────────────
        { mode = "n"; keys = "\\b"; desc = "Toggle background"; }
        { mode = "n"; keys = "\\c"; desc = "Toggle cursorline"; }
        { mode = "n"; keys = "\\C"; desc = "Toggle cursorcolumn"; }
        { mode = "n"; keys = "\\d"; desc = "Toggle diagnostic"; }
        { mode = "n"; keys = "\\h"; desc = "Toggle hlsearch"; }
        { mode = "n"; keys = "\\i"; desc = "Toggle ignorecase"; }
        { mode = "n"; keys = "\\l"; desc = "Toggle list chars"; }
        { mode = "n"; keys = "\\n"; desc = "Toggle line numbers"; }
        { mode = "n"; keys = "\\r"; desc = "Toggle relative numbers"; }
        { mode = "n"; keys = "\\s"; desc = "Toggle spell check"; }
        { mode = "n"; keys = "\\w"; desc = "Toggle wrap"; }
        # ── mini.align ─────────────────────────────────────────────
        { mode = "n"; keys = "ga"; desc = "Align"; }
        { mode = "x"; keys = "ga"; desc = "Align"; }
        { mode = "n"; keys = "gA"; desc = "Align with preview"; }
        { mode = "x"; keys = "gA"; desc = "Align with preview"; }
        # ── mini.splitjoin ─────────────────────────────────────────
        { mode = "n"; keys = "gS"; desc = "Toggle split/join"; }
        # ── Helix-style line motions ───────────────────────────────
        { mode = "n"; keys = "gh"; desc = "Go to line start"; }
        { mode = "x"; keys = "gh"; desc = "Go to line start"; }
        { mode = "n"; keys = "gl"; desc = "Go to line end"; }
        { mode = "x"; keys = "gl"; desc = "Go to line end"; }
        { mode = "n"; keys = "gs"; desc = "Go to first non-whitespace"; }
        { mode = "x"; keys = "gs"; desc = "Go to first non-whitespace"; }
        { mode = "n"; keys = "ge"; desc = "Go to last line"; }
        { mode = "x"; keys = "ge"; desc = "Go to last line"; }
        { mode = "n"; keys = "gd"; desc = "Go to definition"; }
        { mode = "n"; keys = "gi"; desc = "Go to implementation"; }
        { mode = "n"; keys = "gr"; desc = "Go to references"; }
        # ── mini.bracketed [ ] ─────────────────────────────────────
        { mode = "n"; keys = "[b"; desc = "Prev buffer"; }
        { mode = "n"; keys = "]b"; desc = "Next buffer"; }
        { mode = "n"; keys = "[B"; desc = "First buffer"; }
        { mode = "n"; keys = "]B"; desc = "Last buffer"; }
        { mode = "n"; keys = "[c"; desc = "Prev comment block"; }
        { mode = "n"; keys = "]c"; desc = "Next comment block"; }
        { mode = "n"; keys = "[C"; desc = "First comment block"; }
        { mode = "n"; keys = "]C"; desc = "Last comment block"; }
        { mode = "n"; keys = "[d"; desc = "Prev diagnostic"; }
        { mode = "n"; keys = "]d"; desc = "Next diagnostic"; }
        { mode = "n"; keys = "[D"; desc = "First diagnostic"; }
        { mode = "n"; keys = "]D"; desc = "Last diagnostic"; }
        { mode = "n"; keys = "[f"; desc = "Prev file"; }
        { mode = "n"; keys = "]f"; desc = "Next file"; }
        { mode = "n"; keys = "[i"; desc = "Prev indent change"; }
        { mode = "n"; keys = "]i"; desc = "Next indent change"; }
        { mode = "n"; keys = "[j"; desc = "Prev jumplist"; }
        { mode = "n"; keys = "]j"; desc = "Next jumplist"; }
        { mode = "n"; keys = "[l"; desc = "Prev location"; }
        { mode = "n"; keys = "]l"; desc = "Next location"; }
        { mode = "n"; keys = "[L"; desc = "First location"; }
        { mode = "n"; keys = "]L"; desc = "Last location"; }
        { mode = "n"; keys = "[q"; desc = "Prev quickfix"; }
        { mode = "n"; keys = "]q"; desc = "Next quickfix"; }
        { mode = "n"; keys = "[Q"; desc = "First quickfix"; }
        { mode = "n"; keys = "]Q"; desc = "Last quickfix"; }
        { mode = "n"; keys = "[t"; desc = "Prev treesitter node"; }
        { mode = "n"; keys = "]t"; desc = "Next treesitter node"; }
        { mode = "n"; keys = "[u"; desc = "Prev undo state"; }
        { mode = "n"; keys = "]u"; desc = "Next undo state"; }
        { mode = "n"; keys = "[w"; desc = "Prev window"; }
        { mode = "n"; keys = "]w"; desc = "Next window"; }
        { mode = "n"; keys = "[x"; desc = "Prev conflict marker"; }
        { mode = "n"; keys = "]x"; desc = "Next conflict marker"; }
        { mode = "n"; keys = "[y"; desc = "Prev yank"; }
        { mode = "n"; keys = "]y"; desc = "Next yank"; }
        # ── <C-w> window management ────────────────────────────────
        { mode = "n"; keys = "<C-w>h"; desc = "Focus left"; }
        { mode = "n"; keys = "<C-w>j"; desc = "Focus down"; }
        { mode = "n"; keys = "<C-w>k"; desc = "Focus up"; }
        { mode = "n"; keys = "<C-w>l"; desc = "Focus right"; }
        { mode = "n"; keys = "<C-w>v"; desc = "Vertical split"; }
        { mode = "n"; keys = "<C-w>s"; desc = "Horizontal split"; }
        { mode = "n"; keys = "<C-w>c"; desc = "Close window"; }
        { mode = "n"; keys = "<C-w>o"; desc = "Close others"; }
        { mode = "n"; keys = "<C-w>w"; desc = "Next window"; }
        { mode = "n"; keys = "<C-w>p"; desc = "Prev window"; }
        { mode = "n"; keys = "<C-w>="; desc = "Equalize size"; }
        { mode = "n"; keys = "<C-w>H"; desc = "Move far left"; }
        { mode = "n"; keys = "<C-w>J"; desc = "Move far down"; }
        { mode = "n"; keys = "<C-w>K"; desc = "Move far up"; }
        { mode = "n"; keys = "<C-w>L"; desc = "Move far right"; }
        { mode = "n"; keys = "<C-w>T"; desc = "Move to new tab"; }
        { mode = "n"; keys = "<C-w>x"; desc = "Swap with next"; }
        { mode = "n"; keys = "<C-w>r"; desc = "Rotate down/right"; }
        { mode = "n"; keys = "<C-w>R"; desc = "Rotate up/left"; }
        { mode = "n"; keys = "<C-w>+"; desc = "Increase height"; }
        { mode = "n"; keys = "<C-w>-"; desc = "Decrease height"; }
        { mode = "n"; keys = "<C-w>>"; desc = "Increase width"; }
        { mode = "n"; keys = "<C-w><"; desc = "Decrease width"; }
        { mode = "n"; keys = "<C-w>n"; desc = "New window"; }
        { mode = "n"; keys = "<C-w>q"; desc = "Quit window"; }
        { mode = "n"; keys = "<C-w>_"; desc = "Max height"; }
        { mode = "n"; keys = "<C-w>|"; desc = "Max width"; }
      ];
    };
  };

  programs.nvf.settings.vim.keymaps = [
    # ────────── Helix-style line motions ──────────
    { key = "gh"; action = "0"; mode = "n"; desc = "Go to line start"; }
    { key = "gh"; action = "0"; mode = "x"; desc = "Go to line start"; }
    { key = "gl"; action = "$"; mode = "n"; desc = "Go to line end"; }
    { key = "gl"; action = "$"; mode = "x"; desc = "Go to line end"; }
    { key = "gs"; action = "^"; mode = "n"; desc = "Go to first non-whitespace"; }
    { key = "gs"; action = "^"; mode = "x"; desc = "Go to first non-whitespace"; }
    { key = "ge"; action = "G"; mode = "n"; desc = "Go to last line"; }
    { key = "ge"; action = "G"; mode = "x"; desc = "Go to last line"; }
    { key = "gd"; action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'definition' })<CR>"; mode = "n"; desc = "Go to definition"; }
    { key = "gi"; action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'implementation' })<CR>"; mode = "n"; desc = "Go to implementation"; }
    { key = "gr"; action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<CR>"; mode = "n"; desc = "Go to references"; }
    # ────────── Clipboard ──────────
    {
      key = "<leader>y";
      action = ''"+y'';
      mode = "n";
      desc = "Yank to clipboard";
    }
    {
      key = "<leader>y";
      action = ''"+y'';
      mode = "x";
      desc = "Yank to clipboard";
    }
    # ────────── General ──────────
    {
      key = "jk";
      action = "<esc>";
      mode = "i";
      desc = "esc";
    }
    # ────────── yazi ──────────
    {
      key = "<c-y>";
      action = "<cmd>Yazi<cr>";
      mode = "n";
      desc = "yazi";
    }
    # ────────── git ──────────
    {
      key = "<c-g>";
      action = "<cmd>LazyGit<cr>";
      mode = "n";
      desc = "lazygit";
    }
    # ────────── jump2d ──────────
    {
      key = "gw";
      action = "<Cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.word_start)<CR>";
      mode = "n";
      desc = "Jump to word";
    }
    # ──────────────────────────────────────────────────────────────
    # General mappings
    # ──────────────────────────────────────────────────────────────
    {
      key = "[p";
      action = "<Cmd>exe \"put! \" . v:register<CR>";
      mode = "n";
      desc = "Paste Above";
    }
    {
      key = "]p";
      action = "<Cmd>exe \"put \" . v:register<CR>";
      mode = "n";
      desc = "Paste Below";
    }

    # ──────────────────────────────────────────────────────────────
    # Buffer management (Leader + b)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>ba";
      action = "<Cmd>b#<CR>";
      mode = "n";
      desc = "Alternate buffer";
    }
    {
      key = "<leader>bd";
      action = "<Cmd>lua MiniBufremove.delete()<CR>";
      mode = "n";
      desc = "Delete buffer";
    }
    {
      key = "<leader>bD";
      action = "<Cmd>lua MiniBufremove.delete(0, true)<CR>";
      mode = "n";
      desc = "Delete buffer (force)";
    }
    {
      key = "<leader>bs";
      action = "<Cmd>lua require('nvf.utils').new_scratch_buffer()<CR>";
      mode = "n";
      desc = "Scratch buffer";
    }
    {
      key = "<leader>bw";
      action = "<Cmd>lua MiniBufremove.wipeout()<CR>";
      mode = "n";
      desc = "Wipeout buffer";
    }
    {
      key = "<leader>bW";
      action = "<Cmd>lua MiniBufremove.wipeout(0, true)<CR>";
      mode = "n";
      desc = "Wipeout buffer (force)";
    }

    # ──────────────────────────────────────────────────────────────
    # Explore/Edit (Leader + e)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>ed";
      action = "<Cmd>lua MiniFiles.open()<CR>";
      mode = "n";
      desc = "Directory explorer";
    }
    {
      key = "<leader>ef";
      action = "<Cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>";
      mode = "n";
      desc = "File directory";
    }
    {
      key = "<leader>ei";
      action = "<Cmd>edit $MYVIMRC<CR>";
      mode = "n";
      desc = "Edit init.lua";
    }
    {
      key = "<leader>en";
      action = "<Cmd>lua MiniNotify.show_history()<CR>";
      mode = "n";
      desc = "Notifications history";
    }
    {
      key = "<leader>eq";
      action = "<Cmd>copen<CR>";
      mode = "n";
      desc = "Quickfix list";
    }
    {
      key = "<leader>eQ";
      action = "<Cmd>lopen<CR>";
      mode = "n";
      desc = "Location list";
    }
    {
      key = "<leader>ec";
      action = "<Cmd>cclose<CR>";
      mode = "n";
      desc = "Close quickfix";
    }
    {
      key = "<leader>eC";
      action = "<Cmd>lclose<CR>";
      mode = "n";
      desc = "Close location list";
    }

    # ──────────────────────────────────────────────────────────────
    # Fuzzy Find (Leader + f) using mini.pick
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>ff";
      action = "<Cmd>Pick files<CR>";
      mode = "n";
      desc = "Find files";
    }
    {
      key = "<leader>fg";
      action = "<Cmd>Pick grep_live<CR>";
      mode = "n";
      desc = "Live grep";
    }
    {
      key = "<leader>fb";
      action = "<Cmd>Pick buffers<CR>";
      mode = "n";
      desc = "Find buffers";
    }
    {
      key = "<leader>fh";
      action = "<Cmd>Pick help<CR>";
      mode = "n";
      desc = "Find help";
    }
    {
      key = "<leader>fr";
      action = "<Cmd>Pick resume<CR>";
      mode = "n";
      desc = "Resume picker";
    }
    {
      key = "<leader>fs";
      action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'workspace_symbol' })<CR>";
      mode = "n";
      desc = "Workspace symbols";
    }
    {
      key = "<leader>fS";
      action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'document_symbol' })<CR>";
      mode = "n";
      desc = "Document symbols";
    }
    {
      key = "<leader>fd";
      action = "<Cmd>lua MiniExtra.pickers.diagnostic({ scope = 'all' })<CR>";
      mode = "n";
      desc = "Workspace diagnostics";
    }
    {
      key = "<leader>fD";
      action = "<Cmd>lua MiniExtra.pickers.diagnostic({ scope = 'current' })<CR>";
      mode = "n";
      desc = "Buffer diagnostics";
    }
    {
      key = "<leader>f/";
      action = "<Cmd>lua MiniExtra.pickers.history({ scope = '/' })<CR>";
      mode = "n";
      desc = "Search history";
    }
    {
      key = "<leader>f:";
      action = "<Cmd>lua MiniExtra.pickers.history({ scope = ':' })<CR>";
      mode = "n";
      desc = "Command history";
    }

    # ──────────────────────────────────────────────────────────────
    # Git (Leader + g)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>gd";
      action = "<Cmd>Git diff<CR>";
      mode = "n";
      desc = "Git diff";
    }
    {
      key = "<leader>gD";
      action = "<Cmd>Git diff -- %<CR>";
      mode = "n";
      desc = "Git diff (buffer)";
    }
    {
      key = "<leader>ga";
      action = "<Cmd>Git diff --cached<CR>";
      mode = "n";
      desc = "Git staged diff";
    }
    {
      key = "<leader>gA";
      action = "<Cmd>Git diff --cached -- %<CR>";
      mode = "n";
      desc = "Git staged diff (buffer)";
    }
    {
      key = "<leader>gl";
      action = "<Cmd>Git log --oneline<CR>";
      mode = "n";
      desc = "Git log";
    }
    {
      key = "<leader>gL";
      action = "<Cmd>Git log --follow -- %<CR>";
      mode = "n";
      desc = "Git log (buffer)";
    }
    {
      key = "<leader>gs";
      action = "<Cmd>lua MiniGit.show_at_cursor()<CR>";
      mode = "n";
      desc = "Git show at cursor";
    }
    {
      key = "<leader>go";
      action = "<Cmd>lua MiniDiff.toggle_overlay()<CR>";
      mode = "n";
      desc = "Toggle diff overlay";
    }

    # ──────────────────────────────────────────────────────────────
    # Language / LSP (Leader + l)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>la";
      action = "<Cmd>lua vim.lsp.buf.code_action()<CR>";
      mode = "n";
      desc = "Code actions";
    }
    {
      key = "<leader>ld";
      action = "<Cmd>lua vim.diagnostic.open_float()<CR>";
      mode = "n";
      desc = "Diagnostic popup";
    }
    {
      key = "<leader>lf";
      action = "<Cmd>lua require('conform').format()<CR>";
      mode = "n";
      desc = "Format document";
    }
    {
      key = "<leader>li";
      action = "<Cmd>lua vim.lsp.buf.implementation()<CR>";
      mode = "n";
      desc = "Go to implementation";
    }
    {
      key = "<leader>lh";
      action = "<Cmd>lua vim.lsp.buf.hover()<CR>";
      mode = "n";
      desc = "Hover documentation";
    }
    {
      key = "<leader>lr";
      action = "<Cmd>lua vim.lsp.buf.rename()<CR>";
      mode = "n";
      desc = "Rename symbol";
    }
    {
      key = "<leader>lR";
      action = "<Cmd>lua vim.lsp.buf.references()<CR>";
      mode = "n";
      desc = "Find references";
    }
    {
      key = "<leader>ls";
      action = "<Cmd>lua vim.lsp.buf.definition()<CR>";
      mode = "n";
      desc = "Go to definition";
    }
    {
      key = "<leader>lt";
      action = "<Cmd>lua vim.lsp.buf.type_definition()<CR>";
      mode = "n";
      desc = "Go to type definition";
    }

    # Visual mode LSP mappings
    {
      key = "<leader>lf";
      action = "<Cmd>lua require('conform').format()<CR>";
      mode = "x";
      desc = "Format selection";
    }

    # ──────────────────────────────────────────────────────────────
    # Mini Map (Leader + m)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>mt";
      action = "<Cmd>lua MiniMap.toggle()<CR>";
      mode = "n";
      desc = "Toggle minimap";
    }
    {
      key = "<leader>mf";
      action = "<Cmd>lua MiniMap.toggle_focus()<CR>";
      mode = "n";
      desc = "Focus minimap";
    }
    {
      key = "<leader>ms";
      action = "<Cmd>lua MiniMap.toggle_side()<CR>";
      mode = "n";
      desc = "Toggle minimap side";
    }
    {
      key = "<leader>mr";
      action = "<Cmd>lua MiniMap.refresh()<CR>";
      mode = "n";
      desc = "Refresh minimap";
    }

    # ──────────────────────────────────────────────────────────────
    # Other utilities (Leader + o)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>oz";
      action = "<Cmd>lua MiniMisc.zoom()<CR>";
      mode = "n";
      desc = "Zoom toggle";
    }
    {
      key = "<leader>or";
      action = "<Cmd>lua MiniMisc.resize_window()<CR>";
      mode = "n";
      desc = "Resize window";
    }
    {
      key = "<leader>ot";
      action = "<Cmd>lua MiniTrailspace.trim()<CR>";
      mode = "n";
      desc = "Trim trailing spaces";
    }

    # ──────────────────────────────────────────────────────────────
    # Sessions (Leader + s)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>ss";
      action = "<Cmd>lua MiniSessions.select('read')<CR>";
      mode = "n";
      desc = "Select session";
    }
    {
      key = "<leader>sw";
      action = "<Cmd>lua MiniSessions.write()<CR>";
      mode = "n";
      desc = "Save session";
    }
    {
      key = "<leader>sd";
      action = "<Cmd>lua MiniSessions.select('delete')<CR>";
      mode = "n";
      desc = "Delete session";
    }

    # ──────────────────────────────────────────────────────────────
    # Terminal (Leader + t)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>tt";
      action = "<Cmd>vertical term<CR>";
      mode = "n";
      desc = "Terminal (vertical)";
    }
    {
      key = "<leader>tT";
      action = "<Cmd>horizontal term<CR>";
      mode = "n";
      desc = "Terminal (horizontal)";
    }

    # ──────────────────────────────────────────────────────────────
    # Visits / Navigation (Leader + v)
    # ──────────────────────────────────────────────────────────────
    {
      key = "<leader>vv";
      action = "<Cmd>lua MiniVisits.add_label('core')<CR>";
      mode = "n";
      desc = "Add core label";
    }
    {
      key = "<leader>vV";
      action = "<Cmd>lua MiniVisits.remove_label('core')<CR>";
      mode = "n";
      desc = "Remove core label";
    }
    {
      key = "<leader>vl";
      action = "<Cmd>lua MiniVisits.add_label()<CR>";
      mode = "n";
      desc = "Add label";
    }
    {
      key = "<leader>vL";
      action = "<Cmd>lua MiniVisits.remove_label()<CR>";
      mode = "n";
      desc = "Remove label";
    }
  ];
}
