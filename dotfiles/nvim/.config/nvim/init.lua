vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
-- Nixvim's internal module table
-- Can be used to share code throughout init.lua
local _M = {}

-- Set up globals {{{
do
    local nixvim_globals = { loaded_netrw = 1, loaded_netrwPlugin = 1, mapleader = " " }

    for k, v in pairs(nixvim_globals) do
        vim.g[k] = v
    end
end
-- }}}

-- Set up options {{{
do
    local nixvim_options = {
        autoindent = true,
        backup = false,
        clipboard = "unnamedplus",
        colorcolumn = "0",
        expandtab = true,
        hlsearch = true,
        linebreak = true,
        mouse = "",
        relativenumber = true,
        scrolloff = 100,
        shiftwidth = 4,
        sidescrolloff = 8,
        smartindent = true,
        softtabstop = 4,
        swapfile = false,
        tabstop = 4,
        termguicolors = true,
        wrap = false,
    }

    for k, v in pairs(nixvim_options) do
        vim.opt[k] = v
    end
end
-- }}}

require("tokyonight").setup({ style = "night" })

vim.cmd([[colorscheme tokyonight
]])

require("mini.ai").setup({
    custom_textobjects = {
        a = require("mini.ai").gen_spec.treesitter({ a = "@parameter.outer", i = "@parameter.inner" }),
        f = require("mini.ai").gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
    },
    n_lines = 500,
})

require("mini.align").setup({})

require("mini.basics").setup({
    autocommands = { basic = true },
    mappings = { basic = true, option_toggle_prefix = "\\" },
    options = { basic = true, extra_ui = false, win_borders = "default" },
})

require("mini.bracketed").setup({ file = { suffix = "" } })

require("mini.clue").setup({
    clues = {
        { desc = "Goto next window", keys = "<C-w>w", mode = "n" },
        { desc = "Horizontal bottom split", keys = "<C-w>s", mode = "n" },
        { desc = "Vertical right split", keys = "<C-w>v", mode = "n" },
        { desc = "Close window", keys = "<C-w>q", mode = "n" },
        { desc = "Close windows except curretn", keys = "<C-w>o", mode = "n" },
        { desc = "Jump to left split", keys = "<C-w>h", mode = "n" },
        { desc = "Jump to split below", keys = "<C-w>j", mode = "n" },
        { desc = "Jump to split above", keys = "<C-w>k", mode = "n" },
        { desc = "Jump to right split", keys = "<C-w>l", mode = "n" },
        { desc = "Swap with right split", keys = "<C-w>L", mode = "n" },
        { desc = "Swap with split above", keys = "<C-w>K", mode = "n" },
        { desc = "Swap with left split", keys = "<C-w>H", mode = "n" },
        { desc = "Swap with split below", keys = "<C-w>J", mode = "n" },
        { desc = "New split scratch buffer", keys = "<C-w>n", mode = "n" },
        { desc = "Close the current buffer", keys = "<C-w>c", mode = "n" },
        { desc = "Toggle diff overlay", keys = "<C-w>d", mode = "n" },
    },
    triggers = {
        { keys = "<Leader>", mode = { "n", "x" } },
        { keys = "s", mode = "n" },
        { keys = "<C-w>", mode = "n" },
        { keys = "g", mode = "n" },
        { keys = "[", mode = "n" },
        { keys = "]", mode = "n" },
    },
    window = { delay = 0 },
})

require("mini.colors").setup({})

require("mini.comment").setup({})

require("mini.completion").setup({ lsp_completion = {
    snippet_insert = function(s)
        vim.snippet.expand(s)
    end,
} })

require("mini.diff").setup({})

require("mini.extra").setup({})

require("mini.files").setup({})

require("mini.hipatterns").setup({})

require("mini.icons").setup({})

require("mini.indentscope").setup({})

require("mini.jump").setup({})

require("mini.jump2d").setup({ mappings = { start_jumping = "" }, view = { n_steps_ahead = 1 } })

require("mini.move").setup({})

require("mini.notify").setup({})

require("mini.pairs").setup({})

require("mini.pick").setup({ mappings = { scroll_down = "<C-j>", scroll_up = "<C-k>" } })

require("mini.snippets").setup({
    snippets = {
        { body = "if err != nil {\n\treturn err\n}", desc = "Error check and return", prefix = "err" },
        {
            body = 'if err != nil {\n\treturn fmt.Errorf("${1:context}: %w", err)\n}',
            desc = "Error check with formatted wrap",
            prefix = "errf",
        },
        {
            body = "if err != nil {\n\treturn nil, err\n}",
            desc = "Error check for functions with return values",
            prefix = "errcheck",
        },
    },
})

require("mini.statusline").setup({})

require("mini.surround").setup({})

require("mini.tabline").setup({})
MiniIcons.mock_nvim_web_devicons()

require("nvim-ts-autotag").setup({})

require("trouble").setup({})

require("treesitter-context").setup({})

-- Create autogroup for treesitter autocmds
local augroup = vim.api.nvim_create_augroup("nixvim_treesitter", { clear = true })

-- Detect nvim-treesitter API
local has_configs_module = pcall(require, "nvim-treesitter.configs")

if has_configs_module then
    require("nvim-treesitter.configs").setup({ highlight = { enable = true }, indent = { enable = true } })
else
    require("nvim-treesitter").setup({ highlight = { enable = true }, indent = { enable = true } })

    -- Enable features via an autocommand for modern nvim-treesitter
    vim.api.nvim_create_autocmd("FileType", {
        group = augroup,
        pattern = "*",
        callback = function(args)
            local buf = args.buf
            local filetype = vim.bo[buf].filetype
            local lang = vim.treesitter.language.get_lang(filetype)
            if not lang then
                return
            end
            local has_parser = vim.treesitter.language.add(lang)
            if not has_parser then
                return
            end

            local function has_query(query_name)
                return vim.treesitter.query.get(lang, query_name) ~= nil
            end

            local function add_undo_ftplugin(command)
                vim.b.undo_ftplugin = (vim.b.undo_ftplugin and vim.b.undo_ftplugin .. " | " or "") .. command
            end

            local function is_disabled(disabled)
                if type(disabled) == "function" then
                    return disabled(lang, buf, filetype)
                elseif type(disabled) == "table" then
                    for _, disabled_language in ipairs(disabled) do
                        if disabled_language == lang or disabled_language == filetype then
                            return true
                        end
                    end
                end

                return false
            end

            local disabled_highlight = {}
            if has_query("highlights") and not is_disabled(disabled_highlight) then
                vim.treesitter.start(buf, lang)
                add_undo_ftplugin(("call v:lua.vim.treesitter.stop(%d)"):format(buf))

                local vim_syntax = false
                if vim_syntax == true or is_disabled(vim_syntax) then
                    vim.bo[buf].syntax = "ON"
                end
            end
            local disabled_indent = {}
            if has_query("indents") and not is_disabled(disabled_indent) then
                vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                add_undo_ftplugin("setlocal indentexpr<")
            end
        end,
    })
end

require("nvim-tree").setup({})

require("neogit").setup({})

require("markview").setup({ preview = { enable = false } })

require("gitsigns").setup({
    current_line_blame = true,
    current_line_blame_formatter = function(_, blame_info)
        local branch = vim.b.gitsigns_status_dict and vim.b.gitsigns_status_dict.head or ""
        local date = os.date("%Y-%m-%d", blame_info.author_time)
        return {
            {
                string.format(" %s • %s • %s • %s ", branch, blame_info.author, date, blame_info.summary),
                "GitSignsCurrentLineBlame",
            },
        }
    end,
    current_line_blame_opts = { delay = 300, ignore_whitespace = true, virt_text = true, virt_text_pos = "eol" },
})

require("diffview").setup({})

require("dapui").setup({})

require("dap-go").setup({ delve = { path = "dlv" } })

require("conform").setup({
    default_format_opts = { lsp_format = "fallback" },
    formatters = {
        gotmplfmt = {
            command = "gotmplfmt",
            stdin = true,
        },
    },
    formatters_by_ft = {
        go = { "goimports", "gofmt" },
        markdown = { "deno_fmt" },
        nix = { "nixfmt" },
        templ = { "templ" },
        template = { "gotmplfmt" },
        yaml = { "yamlfmt" },
    },
})

local function __nixvim_lsp_on_attach(client, bufnr, event)
    local function __nixvim_user_on_attach()
        vim.schedule(function()
            for _, key in ipairs({ "grr", "grn", "gra", "gri", "grt", "grx" }) do
                pcall(vim.keymap.del, "n", key)
            end
        end)
    end

    __nixvim_user_on_attach()
end

vim.lsp.handlers["client/registerCapability"] = (function(overridden)
    return function(err, res, ctx, ...)
        local result = overridden(err, res, ctx, ...)
        local client = vim.lsp.get_client_by_id(ctx.client_id)
        if client == nil then
            return result
        end

        for bufnr, _ in pairs(client.attached_buffers) do
            __nixvim_lsp_on_attach(client, bufnr, {
                buf = bufnr,
                data = {
                    client_id = client.id,
                },
            })
        end

        return result
    end
end)(vim.lsp.handlers["client/registerCapability"])

-- Set up keybinds {{{
do
    local __nixvim_binds = {
        { action = "<Esc>", key = "jk", mode = "i", options = { silent = true } },
        { action = "<C-\\><C-n>", key = "<Esc>", mode = "t", options = { silent = true } },
        { action = "<cmd>Pick files<cr>", key = "<leader>f", mode = "n", options = { desc = "Files" } },
        {
            action = "<cmd>lua MiniPick.builtin.files()<cr>",
            key = "<leader>F",
            mode = "n",
            options = { desc = "Files (cwd)" },
        },
        { action = "<cmd>Pick buffers<cr>", key = "<leader>b", mode = "n", options = { desc = "Buffers" } },
        { action = "<cmd>Pick grep_live<cr>", key = "<leader>/", mode = "n", options = { desc = "Grep" } },
        { action = "<cmd>Pick resume<cr>", key = "<leader>'", mode = "n", options = { desc = "Resume picker" } },
        {
            action = "<cmd>lua MiniExtra.pickers.list({ scope = 'jump' })<cr>",
            key = "<leader>j",
            mode = "n",
            options = { desc = "Jumplist" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'document_symbol' })<cr>",
            key = "<leader>s",
            mode = "n",
            options = { desc = "Symbols" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'workspace_symbol' })<cr>",
            key = "<leader>S",
            mode = "n",
            options = { desc = "Workspace symbols" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.diagnostic({ scope = 'current' })<cr>",
            key = "<leader>d",
            mode = "n",
            options = { desc = "Diagnostics" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.diagnostic()<cr>",
            key = "<leader>D",
            mode = "n",
            options = { desc = "Workspace diagnostics" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.commands()<cr>",
            key = "<leader>?",
            mode = "n",
            options = { desc = "Commands" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.explorer({ cwd = vim.fn.expand('%:p:h') })<cr>",
            key = "<leader>.",
            mode = "n",
            options = { desc = "Explorer (buffer dir)" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.hover()<cr>",
            key = "<leader>k",
            mode = "n",
            options = { desc = "Hover docs" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.signature_help()<cr>",
            key = "<leader>K",
            mode = "n",
            options = { desc = "Signature help" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.rename()<cr>",
            key = "<leader>rn",
            mode = "n",
            options = { desc = "Rename symbol" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.code_action()<cr>",
            key = "<leader>ca",
            mode = "n",
            options = { desc = "Code action" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.definition()<cr>",
            key = "gd",
            mode = "n",
            options = { desc = "Go to definition" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.declaration()<cr>",
            key = "gD",
            mode = "n",
            options = { desc = "Go to declaration" },
        },
        {
            action = "<cmd>lua vim.lsp.buf.implementation()<cr>",
            key = "gi",
            mode = "n",
            options = { desc = "Go to implementation" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'type_definition' })<cr>",
            key = "gt",
            mode = "n",
            options = { desc = "Go to type definition" },
        },
        {
            action = "<cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<cr>",
            key = "gr",
            mode = "n",
            options = { desc = "References", nowait = true },
        },
        { action = "0", key = "gh", mode = { "n", "x" }, options = { desc = "Line start" } },
        { action = "$", key = "gl", mode = { "n", "x" }, options = { desc = "Line end" } },
        { action = "^", key = "gs", mode = { "n", "x" }, options = { desc = "First non-whitespace" } },
        { action = "G", key = "ge", mode = { "n", "x" }, options = { desc = "Last line" } },
        {
            action = "<Cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.word_start)<CR>",
            key = "gw",
            mode = "n",
            options = { desc = "Jump to word" },
        },
        { action = "%", key = "mm", mode = { "n", "x" }, options = { desc = "Matching bracket" } },
        { action = "<cmd>bnext<CR>", key = "gn", mode = "n", options = { desc = "Next buffer" } },
        { action = "<cmd>bprevious<CR>", key = "gp", mode = "n", options = { desc = "Prev buffer" } },
        {
            action = function()
                MiniAi.move_cursor("left", "a", "f", { search_method = "next" })
            end,
            key = "]f",
            mode = { "n", "x" },
            options = { desc = "Next function" },
        },
        {
            action = function()
                MiniAi.move_cursor("left", "a", "f", { search_method = "prev" })
            end,
            key = "[f",
            mode = { "n", "x" },
            options = { desc = "Prev function" },
        },
        {
            action = function()
                MiniAi.move_cursor("left", "i", "a", { search_method = "next" })
            end,
            key = "]a",
            mode = { "n", "x" },
            options = { desc = "Next parameter" },
        },
        {
            action = function()
                MiniAi.move_cursor("left", "i", "a", { search_method = "prev" })
            end,
            key = "[a",
            mode = { "n", "x" },
            options = { desc = "Prev parameter" },
        },
        { action = "<C-w>h", key = "<C-h>", mode = "n", options = { silent = true } },
        { action = "<C-w>l", key = "<C-l>", mode = "n", options = { silent = true } },
        { action = "<C-w>j", key = "<C-j>", mode = "n", options = { silent = true } },
        { action = "<C-w>k", key = "<C-k>", mode = "n", options = { silent = true } },
        { action = "<C-\\><C-n><C-w>h", key = "<A-h>", mode = "t", options = { silent = true } },
        { action = "<C-\\><C-n><C-w>l", key = "<A-l>", mode = "t", options = { silent = true } },
        { action = "<C-\\><C-n><C-w>j", key = "<A-j>", mode = "t", options = { silent = true } },
        { action = "<C-\\><C-n><C-w>k", key = "<A-k>", mode = "t", options = { silent = true } },
        { action = "5<C-w>>", key = "<C-Right>", mode = "n", options = { silent = true } },
        { action = "5<C-w><", key = "<C-Left>", mode = "n", options = { silent = true } },
        { action = "2<C-w>+", key = "<C-Up>", mode = "n", options = { silent = true } },
        { action = "2<C-w>-", key = "<C-Down>", mode = "n", options = { silent = true } },
        { action = ":bd<CR>", key = "<C-w>c", mode = "n", options = { desc = "Close buffer" } },
        {
            action = "<cmd>Markview splitToggle<CR>",
            key = "<C-w>p",
            mode = "n",
            options = { desc = "Split vertical a markdown preview of current buffer" },
        },
        {
            action = function()
                MiniDiff.toggle_overlay()
            end,
            key = "<C-w>d",
            mode = "n",
            options = { desc = "Toggle diff overlay" },
        },
        {
            action = function()
                vim.cmd(math.floor(vim.o.columns / 3) .. "vsplit | terminal")
            end,
            key = "<C-w>t",
            mode = "n",
            options = { desc = "Terminal (cwd)" },
        },
        { action = "<cmd>undo<cr>", key = "u", mode = "n", options = { desc = "Undo", noremap = true, silent = true } },
        { action = "<cmd>redo<cr>", key = "U", mode = "n", options = { desc = "Redo", noremap = true, silent = true } },
        { action = '"_c', key = "c", mode = { "n", "x" }, options = { desc = "Change without yanking" } },
        { action = '"_C', key = "C", mode = { "n", "x" }, options = { desc = "Change to EOL without yanking" } },
        { action = '"_dP', key = "p", mode = "x", options = { desc = "Paste without losing yank" } },
        { action = '"_diw"0P', key = "<leader>p", mode = "n", options = { desc = "Paste replace word" } },
        { action = ":m '>+1<CR>gv=gv", key = "J", mode = "v", options = { desc = "Move selection down", remap = true } },
        { action = ":m '<-2<CR>gv=gv", key = "K", mode = "v", options = { desc = "Move selection up", remap = true } },
        { action = "<gv", key = "<", mode = "v", options = { desc = "Unindent" } },
        { action = ">gv", key = ">", mode = "v", options = { desc = "Indent" } },
        { action = "mzJ`z", key = ";", mode = { "n", "v" }, options = { desc = "Join lines" } },
        { action = "gcc", key = "<C-c>", mode = "n", options = { remap = true } },
        { action = "gc", key = "<C-c>", mode = "v", options = { remap = true } },
        { action = "<cmd>nohlsearch<CR>", key = "<Esc>", mode = "n" },
        { action = "<cmd>NvimTreeToggle<cr>", key = "<leader>e", mode = "n", options = { desc = "File explorer" } },
        {
            action = "<cmd>lua require('superfile').open()<cr>",
            key = "<leader>y",
            mode = "n",
            options = { desc = "Superfile" },
        },
        { action = "<cmd>LazyGit<cr>", key = "<C-g>", mode = "n", options = { desc = "Lazygit" } },
        { action = "<cmd>Neogit<cr>", key = "<leader>g", mode = "n", options = { desc = "Neogit" } },
        {
            action = "<cmd>Gitsigns toggle_current_line_blame<cr>",
            key = "<leader>gb",
            mode = "n",
            options = { desc = "Toggle inline blame" },
        },
        {
            action = function()
                require("gitsigns").blame_line({ full = true })
            end,
            key = "<leader>gB",
            mode = "n",
            options = { desc = "Blame line (full commit)" },
        },
        {
            action = "<cmd>Gitsigns blame<cr>",
            key = "<leader>gA",
            mode = "n",
            options = { desc = "Annotate file (blame split)" },
        },
        { action = "<cmd>DiffviewOpen<cr>", key = "<leader>Go", mode = "n", options = { desc = "Diffview open" } },
        { action = "<cmd>DiffviewClose<cr>", key = "<leader>Gq", mode = "n", options = { desc = "Diffview close" } },
        {
            action = "<cmd>DiffviewFileHistory %<cr>",
            key = "<leader>Gh",
            mode = "n",
            options = { desc = "File history (current)" },
        },
        {
            action = "<cmd>DiffviewFileHistory<cr>",
            key = "<leader>GH",
            mode = "n",
            options = { desc = "File history (all)" },
        },
        {
            action = "<cmd>DiffviewToggleFiles<cr>",
            key = "<leader>Gt",
            mode = "n",
            options = { desc = "Toggle file panel" },
        },
        { action = "<cmd>DiffviewRefresh<cr>", key = "<leader>Gr", mode = "n", options = { desc = "Diffview refresh" } },
        {
            action = function()
                require("dap").continue()
            end,
            key = "<leader>@c",
            mode = "n",
            options = { desc = "DAP continue/start" },
        },
        {
            action = function()
                require("dap").toggle_breakpoint()
            end,
            key = "<leader>@b",
            mode = "n",
            options = { desc = "DAP toggle breakpoint" },
        },
        {
            action = function()
                require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end,
            key = "<leader>@B",
            mode = "n",
            options = { desc = "DAP conditional breakpoint" },
        },
        {
            action = function()
                require("dap").step_over()
            end,
            key = "<leader>@o",
            mode = "n",
            options = { desc = "DAP step over" },
        },
        {
            action = function()
                require("dap").step_into()
            end,
            key = "<leader>@i",
            mode = "n",
            options = { desc = "DAP step into" },
        },
        {
            action = function()
                require("dap").step_out()
            end,
            key = "<leader>@O",
            mode = "n",
            options = { desc = "DAP step out" },
        },
        {
            action = function()
                require("dap").restart()
            end,
            key = "<leader>@r",
            mode = "n",
            options = { desc = "DAP restart" },
        },
        {
            action = function()
                require("dap").terminate()
            end,
            key = "<leader>@t",
            mode = "n",
            options = { desc = "DAP terminate" },
        },
        {
            action = function()
                require("dapui").toggle()
            end,
            key = "<leader>@u",
            mode = "n",
            options = { desc = "DAP UI toggle" },
        },
        {
            action = function()
                require("dap.ui.widgets").hover()
            end,
            key = "<leader>@h",
            mode = "n",
            options = { desc = "DAP hover" },
        },
        {
            action = function()
                require("dap").clear_breakpoints()
            end,
            key = "<leader>@x",
            mode = "n",
            options = { desc = "DAP clear breakpoints" },
        },
        {
            action = function()
                require("dap").run_last()
            end,
            key = "<leader>@l",
            mode = "n",
            options = { desc = "DAP run last" },
        },
    }
    for i, map in ipairs(__nixvim_binds) do
        vim.keymap.set(map.mode, map.key, map.action, map.options)
    end
end
-- }}}

do
    local cmds = { Fmt = { command = "lua require('conform').format()", options = { desc = "Format buffer" } } }
    for name, cmd in pairs(cmds) do
        vim.api.nvim_create_user_command(name, cmd.command, cmd.options or {})
    end
end

-- LSP {{{
do
    vim.lsp.inlay_hint.enable(true)
    local __lspCapabilities = function()
        local capabilities = vim.lsp.protocol.make_client_capabilities()

        return capabilities
    end

    local __setup = { capabilities = __lspCapabilities() }

    local __wrapConfig = function(cfg)
        if cfg == nil then
            cfg = __setup
        else
            cfg = vim.tbl_extend("keep", cfg, __setup)
        end
        return cfg
    end

    vim.lsp.config("bashls", __wrapConfig({}))
    vim.lsp.enable("bashls")
    vim.lsp.config("gopls", __wrapConfig({}))
    vim.lsp.enable("gopls")
    vim.lsp.config("html", __wrapConfig({}))
    vim.lsp.enable("html")
    vim.lsp.config(
        "jdtls",
        __wrapConfig({
            settings = {
                java = {
                    configuration = { updateBuildConfiguration = "automatic" },
                    import = {
                        gradle = {
                            java = { home = "/etc/jdk-17" },
                        },
                    },
                },
            },
        })
    )
    vim.lsp.enable("jdtls")
    vim.lsp.config("jsonls", __wrapConfig({}))
    vim.lsp.enable("jsonls")
    vim.lsp.config("lua_ls", __wrapConfig({}))
    vim.lsp.enable("lua_ls")
    vim.lsp.config("marksman", __wrapConfig({}))
    vim.lsp.enable("marksman")
    vim.lsp.config("nil_ls", __wrapConfig({ settings = { ["nil"] = { formatting = { command = { "nixfmt" } } } } }))
    vim.lsp.enable("nil_ls")
    vim.lsp.config("pylsp", __wrapConfig({}))
    vim.lsp.enable("pylsp")
    vim.lsp.config("qmlls", __wrapConfig({}))
    vim.lsp.enable("qmlls")
    vim.lsp.config("tailwindcss", __wrapConfig({ filetypes = { "templ" } }))
    vim.lsp.enable("tailwindcss")
    vim.lsp.config("templ", __wrapConfig({}))
    vim.lsp.enable("templ")
    vim.lsp.config("tilt_ls", __wrapConfig({ filetypes = { "tiltfile" } }))
    vim.lsp.enable("tilt_ls")
    vim.lsp.config(
        "ts_ls",
        __wrapConfig({
            filetypes = {
                "javascript",
                "javascriptreact",
                "javascript.jsx",
                "typescript",
                "typescriptreact",
                "typescript.tsx",
            },
        })
    )
    vim.lsp.enable("ts_ls")
    vim.lsp.config("yamlls", __wrapConfig({}))
    vim.lsp.enable("yamlls")
end
-- }}}

require("superfile").setup({
    resume = true,
})

local function fix_jump2d_hl()
    vim.api.nvim_set_hl(0, "MiniJump2dSpotAhead", { link = "MiniJump2dSpot" })
    vim.api.nvim_set_hl(0, "MiniJump2dSpotUnique", { link = "MiniJump2dSpot" })
end
fix_jump2d_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = fix_jump2d_hl })

local dap = require("dap")

local dap_keys = {
    { "c", dap.continue, "DAP continue" },
    { "i", dap.step_into, "DAP step into" },
    { "o", dap.step_over, "DAP step over" },
    { "u", dap.step_out, "DAP step out" },
    { "b", dap.step_back, "DAP step back" },
    { "r", dap.restart, "DAP restart" },
    { "t", dap.terminate, "DAP terminate" },
    { "d", dap.disconnect, "DAP disconnect" },
}

local session_active = false

local function set_buf_maps(bufnr)
    for _, entry in ipairs(dap_keys) do
        vim.keymap.set("n", entry[1], entry[2], { buffer = bufnr, desc = entry[3] })
    end
end

local function del_buf_maps(bufnr)
    for _, entry in ipairs(dap_keys) do
        pcall(vim.keymap.del, "n", entry[1], { buffer = bufnr })
    end
end

local function attach()
    session_active = true
    set_buf_maps(0)
end

local function detach()
    session_active = false
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        del_buf_maps(bufnr)
    end
end

-- make DAP keys available in every buffer (any file, dapui windows, ...)
-- while a debug session is running, and nothing leaks after it ends
vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        if session_active then
            set_buf_maps(0)
        end
    end,
})

local dapui = require("dapui")
dap.listeners.after.event_initialized["dapui_open"] = function()
    dapui.open()
end
dap.listeners.before.event_terminated["dapui_close"] = function()
    dapui.close()
end
dap.listeners.before.event_exited["dapui_close"] = function()
    dapui.close()
end

dap.listeners.after.event_initialized["session_keymaps"] = attach
dap.listeners.before.event_terminated["session_keymaps"] = detach
dap.listeners.before.event_exited["session_keymaps"] = detach

local function quickshell_root(bufnr)
    local name = vim.api.nvim_buf_get_name(bufnr)
    local dir = vim.fs.normalize(vim.fn.fnamemodify(name ~= "" and name or vim.fn.getcwd(), ":p"))
    if vim.fn.isdirectory(dir) == 0 then
        dir = vim.fn.fnamemodify(dir, ":h")
    end

    while dir and dir ~= "" and dir ~= "/" do
        if
            vim.fn.filereadable(dir .. "/core/go.mod") == 1
            and vim.fn.filereadable(dir .. "/quickshell/shell.qml") == 1
        then
            return dir
        end
        local parent = vim.fn.fnamemodify(dir, ":h")
        if parent == dir then
            break
        end
        dir = parent
    end
end

local function quickshell_mains(root)
    local core = root .. "/core"
    local makefile = io.open(core .. "/Makefile", "r")
    if makefile then
        local source
        for line in makefile:lines() do
            source = line:match("^%s*SOURCE_DIR%s*[:?]?=%s*([^%s#]+)")
            if source then
                break
            end
        end
        makefile:close()
        if source then
            local dir = core .. "/" .. source:gsub("/+$", "")
            if vim.fn.filereadable(dir .. "/main.go") == 1 then
                return { dir }
            end
        end
    end

    local dirs = {}
    for _, main in ipairs(vim.fn.glob(core .. "/cmd/*/main.go", false, true)) do
        table.insert(dirs, vim.fn.fnamemodify(main, ":h"))
    end
    table.sort(dirs)
    return dirs
end

local function quickshell_app_id(root, pkg)
    local file = io.open(root .. "/core/cmd/" .. pkg .. "/shellapp.go", "r")
    if not file then
        return pkg
    end
    local source = file:read("*a")
    file:close()
    return source:match('ID:%s*"([^"]+)"') or pkg
end

local function stop_runtime_instances(id)
    local dir = vim.env.XDG_RUNTIME_DIR
    if not dir then
        return
    end

    for _, name in ipairs(vim.fn.readdir(dir)) do
        if name:match("^" .. vim.pesc(id) .. "%-%d+%.pid$") then
            local parent = name:match("^" .. vim.pesc(id) .. "%-(%d+)%.pid$")
            local child = vim.fn.readfile(dir .. "/" .. name)[1]
            for _, pid in ipairs({ child, parent }) do
                if pid and pid ~= "" then
                    vim.fn.system({ "kill", "-TERM", tostring(pid) })
                end
            end
        end
    end
end

local function stop_quickshell_instance(root, pkg)
    local id = quickshell_app_id(root, pkg)
    vim.notify("Stopping running " .. pkg .. " instance for debugging", vim.log.levels.INFO)
    vim.fn.system({ "systemctl", "--user", "stop", pkg .. ".service" })
    vim.fn.system({ "pkill", "-TERM", "-x", pkg })
    stop_runtime_instances(id)
    vim.fn.system({ "pkill", "-TERM", "-f", "quickshell.*" .. id })
    vim.fn.system({ "qs", "kill", "-p", root .. "/quickshell" })
    vim.wait(2000, function()
        vim.fn.system({ "pgrep", "-x", pkg })
        if vim.v.shell_error == 0 then
            return false
        end
        vim.fn.system({ "pgrep", "-f", "quickshell.*" .. id })
        return vim.v.shell_error ~= 0
    end, 50)
end

dap.providers.configs["quickshell.go"] = function(bufnr)
    local root = quickshell_root(bufnr)
    if not root then
        return {}
    end

    local project = vim.fn.fnamemodify(root, ":t")
    local core = root .. "/core"
    local configs = {}

    for _, program in ipairs(quickshell_mains(root)) do
        local pkg = vim.fn.fnamemodify(program, ":t")
        table.insert(configs, {
            type = "go",
            name = "Quickshell: " .. project .. " (" .. pkg .. ")",
            request = "launch",
            program = program,
            args = { "run", "-c", root .. "/quickshell" },
            cwd = core,
            dlvCwd = core,
            outputMode = "remote",
            _quickshell_stop = { root = root, pkg = pkg },
        })
    end

    return configs
end

dap.listeners.on_config["quickshell_stop"] = function(config)
    local stop = config._quickshell_stop
    if stop then
        config._quickshell_stop = nil
        stop_quickshell_instance(stop.root, stop.pkg)
    end
    return config
end

-- Set up autogroups {{
do
    local __nixvim_autogroups = { nixvim_binds_LspAttach = { clear = true }, nixvim_lsp_on_attach = { clear = false } }

    for group_name, options in pairs(__nixvim_autogroups) do
        vim.api.nvim_create_augroup(group_name, options)
    end
end
-- }}
-- Set up autocommands {{
do
    local __nixvim_autocommands = {
        {
            callback = function(event)
                do
                    -- client and bufnr are supplied to the builtin `on_attach` callback,
                    -- so make them available in scope for our global `onAttach` impl
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    if client == nil then
                        return
                    end

                    __nixvim_lsp_on_attach(client, event.buf, event)
                end
            end,
            desc = "Run LSP onAttach",
            event = "LspAttach",
            group = "nixvim_lsp_on_attach",
        },
        {
            callback = function(args)
                do
                    local __nixvim_binds = {}

                    for i, map in ipairs(__nixvim_binds) do
                        local options = vim.tbl_extend("keep", map.options or {}, { buffer = args.buf })
                        vim.keymap.set(map.mode, map.key, map.action, options)
                    end
                end
            end,
            desc = "Load keymaps for LspAttach",
            event = "LspAttach",
            group = "nixvim_binds_LspAttach",
        },
    }

    for _, autocmd in ipairs(__nixvim_autocommands) do
        vim.api.nvim_create_autocmd(autocmd.event, {
            group = autocmd.group,
            pattern = autocmd.pattern,
            buffer = autocmd.buffer,
            desc = autocmd.desc,
            callback = autocmd.callback,
            command = autocmd.command,
            once = autocmd.once,
            nested = autocmd.nested,
        })
    end
end
-- }}
