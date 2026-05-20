{ self, pkgs, ... }:

{
  programs.nixvim.opts = {
    # Left column and similar settings
    number = true; # display line numbers
    relativenumber = true; # display relative line number
    numberwidth = 2; # set width of line number column
    signcolumn = "yes"; # always show sign column
    wrap = false; # display line as single line
    scrolloff = 100; # number of lines to keep above/below cursor
    sidescrolloff = 8; # number of columns to keep to the left/right of cursor

    # Tab spacin/behaviour
    expandtab = true; # converts tabs to spaces
    shiftwidth = 4; # number of spaces inserted for each indentation level
    tabstop = 4; # number of spaces inserted for tab character
    softtabstop = 4; # number of spaces inserted for <Tab> key
    smartindent = true; # enable smart indentation
    breakindent = true; # enable line breaking indentation

    # General Behaviors
    backup = false; # disable backup file creation
    clipboard = "unnamedplus"; # enable system clipboard access
    conceallevel = 0; # show convealed characters in markdown files
    fileencoding = "utf-8"; # set file encoding to UTF-8
    mouse = "a"; # enable mouse support
    showmode = false; # hide mode display
    splitbelow = true; # force horizontal splits below current window
    splitright = true; # force vertical splits right of current window
    termguicolors = true; # enable term GUI colors
    timeoutlen = 1000; # enable persistent undo
    undofile = true; # enable persistent undo
    updatetime = 100; # set faster completion
    writebackup = false; # prevent editing of files being edited elsewhere
    cursorline = true; # highlight current line

    # Searching Behaviors
    hlsearch = true; # highlight all matches in search
    ignorecase = true; # ignore case in search
    smartcase = true; # match case if explicitly stated
  };

  programs.nixvim.globals = {
    loaded_netrw = 1;
    loaded_netrwPlugin = 1;
  };
}
