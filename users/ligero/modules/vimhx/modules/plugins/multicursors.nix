{ pkgs, ... }:
{
  programs.nixvim.extraPlugins = [ pkgs.vimPlugins.multicursor-nvim ];

  programs.nixvim.extraConfigLua = ''
    local mc = require("multicursor-nvim")
    mc.setup()

    -- Helix: C = add cursor on next line
    vim.keymap.set({ "n", "v" }, "C", function() mc.lineAddCursor(1) end, { desc = "Cursor below (Helix C)" })
    -- Helix: Alt+C = add cursor on prev line
    vim.keymap.set({ "n", "v" }, "<A-C>", function() mc.lineAddCursor(-1) end, { desc = "Cursor above (Helix Alt+C)" })
    -- Helix: s in visual = cursor per regex match within selection
    vim.keymap.set("v", "s", function() mc.matchCursors() end, { desc = "Match cursors in selection (Helix s)" })
    -- Helix: Alt+s = split selection into lines, cursor per line
    vim.keymap.set("v", "<A-s>", function() mc.splitCursors() end, { desc = "Split by lines (Helix Alt+s)" })
    -- Helix: , = collapse all to primary cursor
    vim.keymap.set({ "n", "v" }, ",", function() mc.clearCursors() end, { desc = "Keep primary only (Helix ,)" })
    -- Helix: Alt+, = remove primary cursor
    vim.keymap.set({ "n", "v" }, "<A-,>", function() mc.deleteCursor() end, { desc = "Remove primary (Helix Alt+,)" })
    -- add/skip cursor at next/prev match
    vim.keymap.set({ "n", "v" }, "<C-n>", function() mc.matchAddCursor(1) end, { desc = "Add cursor at next match" })
    vim.keymap.set({ "n", "v" }, "<C-p>", function() mc.matchSkipCursor(1) end, { desc = "Skip to next match" })

    -- Esc: disable cursors → clear cursors → nohlsearch
    vim.keymap.set("n", "<Esc>", function()
      if not mc.cursorsEnabled() then
        mc.enableCursors()
      elseif mc.hasCursors() then
        mc.clearCursors()
      else
        vim.cmd("nohlsearch")
      end
    end)

    vim.api.nvim_set_hl(0, "MultiCursorCursor",          { link = "Cursor" })
    vim.api.nvim_set_hl(0, "MultiCursorVisual",          { link = "Visual" })
    vim.api.nvim_set_hl(0, "MultiCursorSign",            { link = "SignColumn" })
    vim.api.nvim_set_hl(0, "MultiCursorMatchPreview",    { link = "Search" })
    vim.api.nvim_set_hl(0, "MultiCursorDisabledCursor",  { link = "Visual" })
    vim.api.nvim_set_hl(0, "MultiCursorDisabledVisual",  { link = "Visual" })
    vim.api.nvim_set_hl(0, "MultiCursorDisabledSign",    { link = "SignColumn" })
  '';
}
