{ ... }:
{
  programs.nixvim.plugins.mini = {
    enable = true;
    mockDevIcons = true;
    modules = {
      # Text editing
      ai = { };
      align = { };
      comment = { };
      move = { };
      pairs = { };
      snippets = { };
      surround = {
        mappings = {
          add = "ma";
          delete = "md";
          find = "mf";
          find_left = "mF";
          highlight = "mh";
          replace = "mr";
          update_n_lines = "mn";
          suffix_last = "l";
          suffix_next = "n";
        };
      };
      # Workflow
      basics = { };
      bracketed = { };
      bufremove = { };
      extra = { };
      jump = { };
      jump2d = {
        view.n_steps_ahead = 1;
        mappings.start_jumping = "";
      };
      pick = { };
      clue = {
        window.delay = 0;
        triggers = [
          { mode = [ "n" "x" ]; keys = "<Leader>"; }
          { mode = [ "n" "x" ]; keys = "g"; }
          { mode = [ "n" "x" ]; keys = "m"; }
          { mode = "n"; keys = "["; }
          { mode = "n"; keys = "]"; }
          { mode = "n"; keys = "\\"; }
          { mode = "n"; keys = "\""; }
          { mode = "n"; keys = "<C-w>"; }
        ];
        clues = [
          { mode = "n"; keys = "<Leader>G"; desc = "Debugger"; }
          { mode = "n"; keys = "<Leader>f"; desc = "+find"; }
          { mode = "n"; keys = "m"; desc = "+surround/match"; }
          { mode = "n"; keys = "mm"; desc = "Jump to matching bracket"; }
          { mode = "x"; keys = "mm"; desc = "Jump to matching bracket"; }
          { mode = "n"; keys = "ma"; desc = "Surround add"; }
          { mode = "n"; keys = "md"; desc = "Surround delete"; }
          { mode = "n"; keys = "mf"; desc = "Surround find right"; }
          { mode = "n"; keys = "mF"; desc = "Surround find left"; }
          { mode = "n"; keys = "mh"; desc = "Surround highlight"; }
          { mode = "n"; keys = "mr"; desc = "Surround replace"; }
          { mode = "n"; keys = "mn"; desc = "Surround update n_lines"; }
          { mode = "x"; keys = "ma"; desc = "Surround add"; }
        ];
      };
      # Appearance
      animate = { };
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
