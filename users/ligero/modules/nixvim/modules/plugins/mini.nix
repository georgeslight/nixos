{ ... }:
{
  programs.nixvim.plugins.mini = {
    enable = true;
    mockDevIcons = true; # Whether to tell mini.icons to emulate nvim-web-devicons for plugins that don’t natively support it.
    modules = {
      # Text editing
      # ai = { };
      align = { };
      comment = { };
      move = { };
      pairs = { };
      snippets = {
        snippets = [
          { prefix = "err";      body = "if err != nil {\n\treturn err\n}";                                                 desc = "Error check and return"; }
          { prefix = "errf";     body = "if err != nil {\n\treturn fmt.Errorf(\"\${1:context}: %w\", err)\n}";              desc = "Error check with formatted wrap"; }
          { prefix = "errcheck"; body = "if err != nil {\n\treturn nil, err\n}";                                            desc = "Error check for functions with return values"; }
        ];
      };
      surround = {
        # mappings = {
        #   add = "ma";
        #   delete = "md";
        #   find = "mf";
        #   find_left = "mF";
        #   highlight = "mh";
        #   replace = "mr";
        #   update_n_lines = "mn";
        #   suffix_last = "l";
        #   suffix_next = "n";
        # };
      };
      # Workflow
      basics = { };
      bracketed = { };
      # bufremove = { };
      jump = { };
      jump2d = {
          view.n_steps_ahead = 1;
          mappings.start_jumping = "";
      };
      completion = { };
      extra = { };
      pick = {
        mappings = {
          scroll_down = "<C-j>";
          scroll_up = "<C-k>";
        };
      };
      clue = {
        window.delay = 0;
        triggers = [
          {
            mode = [
              "n"
              "x"
            ];
            keys = "<Leader>";
          }
          {
            mode = "n";
            keys = "s";
          }
              { mode = "n"; keys = "<C-w>"; }
              { mode = "n"; keys = "g"; }
              { mode = "n"; keys = "["; }
              { mode = "n"; keys = "]"; }
          #     { mode = [ "n" "x" ]; keys = "m"; }
          #     { mode = [ "n" "x" ]; keys = "c"; }
          #     { mode = [ "n" "x" ]; keys = "d"; }
          #     { mode = [ "n" "x" ]; keys = "y"; }
          #     { mode = [ "n" "x" ]; keys = "v"; }
          #     { mode = "n"; keys = "\\"; }
          #     { mode = "n"; keys = "\""; }

        ];
        # clues = [
        # { mode = "n"; keys = "<Leader>G"; desc = "Debugger"; }
        #     { mode = "n"; keys = "<Leader>f"; desc = "+find"; }
        #     { mode = "n"; keys = "<Leader>."; desc = "Find files (buffer dir)"; }
        #     # { mode = "n"; keys = "m"; desc = "+surround/match"; }
        #     { mode = "n"; keys = "mm"; desc = "Jump to matching bracket"; }
        #     { mode = "x"; keys = "mm"; desc = "Jump to matching bracket"; }
        #     # { mode = "n"; keys = "ma"; desc = "Surround add"; }
        #     # { mode = "n"; keys = "md"; desc = "Surround delete"; }
        #     # { mode = "n"; keys = "mf"; desc = "Surround find right"; }
        #     # { mode = "n"; keys = "mF"; desc = "Surround find left"; }
        #     # { mode = "n"; keys = "mh"; desc = "Surround highlight"; }
        #     # { mode = "n"; keys = "mr"; desc = "Surround replace"; }
        #     # { mode = "n"; keys = "mn"; desc = "Surround update n_lines"; }
        #     # { mode = "x"; keys = "ma"; desc = "Surround add"; }
        #     # Text objects — inner
        #     { mode = "n"; keys = "ciw"; desc = "Change inner word"; }
        #     { mode = "n"; keys = "diw"; desc = "Delete inner word"; }
        #     { mode = "n"; keys = "yiw"; desc = "Yank inner word"; }
        #     { mode = "n"; keys = "viw"; desc = "Select inner word"; }
        #     { mode = "n"; keys = "ci\""; desc = "Change inside \"\""; }
        #     { mode = "n"; keys = "di\""; desc = "Delete inside \"\""; }
        #     { mode = "n"; keys = "yi\""; desc = "Yank inside \"\""; }
        #     { mode = "n"; keys = "vi\""; desc = "Select inside \"\""; }
        #     { mode = "n"; keys = "ci'"; desc = "Change inside ''"; }
        #     { mode = "n"; keys = "di'"; desc = "Delete inside ''"; }
        #     { mode = "n"; keys = "yi'"; desc = "Yank inside ''"; }
        #     { mode = "n"; keys = "vi'"; desc = "Select inside ''"; }
        #     { mode = "n"; keys = "ci("; desc = "Change inside ()"; }
        #     { mode = "n"; keys = "di("; desc = "Delete inside ()"; }
        #     { mode = "n"; keys = "yi("; desc = "Yank inside ()"; }
        #     { mode = "n"; keys = "vi("; desc = "Select inside ()"; }
        #     { mode = "n"; keys = "ci{"; desc = "Change inside {}"; }
        #     { mode = "n"; keys = "di{"; desc = "Delete inside {}"; }
        #     { mode = "n"; keys = "yi{"; desc = "Yank inside {}"; }
        #     { mode = "n"; keys = "vi{"; desc = "Select inside {}"; }
        #     { mode = "n"; keys = "ci["; desc = "Change inside []"; }
        #     { mode = "n"; keys = "di["; desc = "Delete inside []"; }
        #     { mode = "n"; keys = "yi["; desc = "Yank inside []"; }
        #     { mode = "n"; keys = "vi["; desc = "Select inside []"; }
        #     { mode = "n"; keys = "cit"; desc = "Change inside tag"; }
        #     { mode = "n"; keys = "dit"; desc = "Delete inside tag"; }
        #     { mode = "n"; keys = "yit"; desc = "Yank inside tag"; }
        #     { mode = "n"; keys = "vit"; desc = "Select inside tag"; }
        #     { mode = "n"; keys = "cis"; desc = "Change inner sentence"; }
        #     { mode = "n"; keys = "cip"; desc = "Change inner paragraph"; }
        #     { mode = "n"; keys = "vip"; desc = "Select inner paragraph"; }
        # ];
      };
      diff = { };
      # Appearance
      # animate = { };
      colors = { };
      hipatterns = { };
      icons = { };
      indentscope = { };
      notify = { };
      statusline = { };
      tabline = { };
    };
  };

  programs.nixvim.extraConfigLua = ''
    local function fix_jump2d_hl()
      vim.api.nvim_set_hl(0, "MiniJump2dSpotAhead",  { link = "MiniJump2dSpot" })
      vim.api.nvim_set_hl(0, "MiniJump2dSpotUnique", { link = "MiniJump2dSpot" })
    end
    fix_jump2d_hl()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = fix_jump2d_hl })
  '';
}
