{ ... }:
{
  programs.nixvim.globals = {
    mapleader = " ";
    loaded_netrw = 1;
    loaded_netrwPlugin = 1;
  };

  programs.nixvim.opts = {
    # Line numbers
    # number = true; # managed by mini.basics
    # relativenumber = true; # managed by mini.basics
    # numberwidth = 2;
    # signcolumn = "yes"; # managed by mini.basics
    colorcolumn = "0";

    # Wrapping
    wrap = false;
    # linebreak = true;
    # breakindent = true; # managed by mini.basics

    # Scroll
    scrolloff = 100;
    sidescrolloff = 8;

    # Tabs / indent
    expandtab = true;
    shiftwidth = 4;
    tabstop = 4;
    softtabstop = 4;
    smartindent = true;
    autoindent = true;

    # Files
    # undofile = true; # managed by mini.basics
    swapfile = false;
    backup = false;
    # writebackup = false;

    # UI
    # cursorline = true; # managed by mini.basics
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
    # ignorecase = true; # managed by mini.basics
    # smartcase = true; # managed by mini.basics
    # incsearch = true; # managed by mini.basics

    # Completion
    # completeopt = "menuone,noselect,fuzzy,nosort";
    # pumheight = 10;

    # Splits
    # splitbelow = true; # managed by mini.basics
    # splitright = true; # managed by mini.basics
    # splitkeep = "screen";

    # Misc
    mouse = "";
    clipboard = "unnamedplus";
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
}
