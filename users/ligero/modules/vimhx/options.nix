{ ... }:
{
  programs.nixvim.globals = {
    mapleader = " ";
    loaded_netrw = 1;
    loaded_netrwPlugin = 1;
  };

  programs.nixvim.opts = {
    # Line numbers
    number = true;
    relativenumber = true;
    # numberwidth = 2;
    # signcolumn = "yes";
    # colorcolumn = "0";

    # Wrapping
    # wrap = false;
    # linebreak = true;
    # breakindent = true;

    # Scroll
    # scrolloff = 25;
    # sidescrolloff = 8;

    # Tabs / indent
    expandtab = true;
    shiftwidth = 4;
    tabstop = 4;
    softtabstop = 4;
    smartindent = true;
    autoindent = true;

    # Files
    # undofile = true;
    # swapfile = false;
    # backup = false;
    # writebackup = false;

    # UI
    # cursorline = true;
    # showmode = false;
    # ruler = false;
    # termguicolors = true;
    # winborder = "single";
    # list = true;
    # listchars = "extends:…,nbsp:␣,precedes:…,tab:> ";
    # fillchars = "eob: ,fold:╌";

    # Folding
    # foldmethod = "indent";
    # foldlevel = 10;
    # foldnestmax = 10;
    # foldtext = "";

    # Search
    # hlsearch = true;
    # ignorecase = true;
    # smartcase = true;
    # incsearch = true;

    # Completion
    # completeopt = "menuone,noselect,fuzzy,nosort";
    # pumheight = 10;

    # Splits
    # splitbelow = true;
    # splitright = true;
    # splitkeep = "screen";

    # Misc
    # mouse = "";
    # clipboard = "unnamedplus";
    # fileencoding = "utf-8";
    # timeoutlen = 1000;
    # updatetime = 100;
    # conceallevel = 0;
    # virtualedit = "block";
    # switchbuf = "usetab";
    # shortmess = "CFOSWaco";
    # iskeyword = "@,48-57,_,192-255,-";
    # spelloptions = "camel";
  };

  # programs.nixvim.extraConfigLua = ''
  #   for _, k in ipairs({ 'grr', 'gri', 'grt', 'grx', 'gra', 'grn' }) do
  #     pcall(vim.keymap.del, 'n', k)
  #   end

  #   vim.o.mousescroll = 'ver:25,hor:6'
  #   vim.o.shada = "'100,<50,s10,:1000,/100,@100,h"
  #   vim.o.formatlistpat = [[^\s*[0-9\-\+\*]\+[\.\)]*\s\+]]
  #   vim.o.formatoptions = 'rqnl1j'

  #   vim.api.nvim_create_autocmd("FileType", {
  #     pattern = "markdown",
  #     callback = function()
  #       vim.opt_local.tabstop = 2
  #       vim.opt_local.shiftwidth = 2
  #       vim.opt_local.softtabstop = 2
  #     end,
  #   })

  #   vim.diagnostic.config({
  #     signs = { priority = 9999, severity = { min = 'WARN', max = 'ERROR' } },
  #     underline = { severity = { min = 'HINT', max = 'ERROR' } },
  #     virtual_lines = false,
  #     virtual_text = {
  #       current_line = true,
  #       severity = { min = 'ERROR', max = 'ERROR' },
  #     },
  #     update_in_insert = false,
  #   })
  # '';

  # programs.nixvim.extraConfigLuaPost = ''
  #   vim.api.nvim_create_autocmd("VimEnter", {
  #     once = true,
  #     callback = function()
  #       vim.keymap.set('n', '%', 'ggVG', { noremap = true, desc = "Select all" })
  #     end,
  #   })
  # '';
}
