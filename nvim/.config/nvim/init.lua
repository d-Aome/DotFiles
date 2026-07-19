-- =====================================================================

-- =====================================================================
-- ========                                    .-----.          ========
-- ========         .----------------------.   | === |          ========
-- ========         |.-""""""""""""""""""-.|   |-----|          ========
-- ========         ||                    ||   | === |          ========
-- ========         ||   KICKSTART.NVIM   ||   |-----|          ========
-- ========         ||                    ||   | === |          ========
-- ========         ||                    ||   |-----|          ========
-- ========         ||:Tutor              ||   |:::::|          ========
-- ========         |'-..................-'|   |____o|          ========
-- ========         `"")----------------(""`   ___________      ========
-- ========        /::::::::::|  |::::::::::\  \ no mouse \     ========
-- ========       /:::========|  |==hjkl==:::\  \ required \    ========
-- ========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
-- ========                                                     ========
-- =====================================================================
-- =====================================================================
--
-- What is Kickstart?
--
--   Kickstart.nvim is *not* a distribution.
--
--   Kickstart.nvim is a starting point for your own configuration.
--     The goal is that you can read every line of code, top-to-bottom, understand
--     what your configuration is doing, and modify it to suit your needs.
--
--     Once you've done that, you can start exploring, configuring and tinkering to
--     make Neovim your own! That might mean leaving Kickstart just the way it is for a while
--     or immediately breaking it into modular pieces. It's up to you!
--
--     If you don't know anything about Lua, I recommend taking some time to read through
--     a guide. One possible example which will only take 10-15 minutes:
--       - https://learnxinyminutes.com/docs/lua/
--
--     After understanding a bit more about Lua, you can use `:help lua-guide` as a
--     reference for how Neovim integrates Lua.
--     - :help lua-guide
--     - (or HTML version): https://neovim.io/doc/user/lua-guide.html
--
--
-- Kickstart Guide:
--
--   TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.
--
--     If you don't know what this means, type the following:
--       - <escape key>
--       - :
--       - Tutor
--       - <enter key>
--
--     (If you already know the Neovim basics, you can skip this step.)
--
--   Once you've completed that, you can continue working through **AND READING** the rest
--   of the kickstart init.lua.
--
--   Next, run AND READ `:help`.
--     This will open up a help window with some basic information
--     about reading, navigating and searching the builtin help documentation.
--
--     This should be the first place you go to look when you're stuck or confused
--     with something. It's one of my favorite Neovim features.
--
--     MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
--     which is very useful when you're not exactly sure of what you're looking for.
--
--   I have left several `:help X` comments throughout the init.lua
--     These are hints about where to find more information about the relevant settings,
--     plugins or Neovim features used in Kickstart.
--
--    NOTE: Look for lines like this
--
--     Throughout the file. These are for you, the reader, to help you understand what is happening.
--     Feel free to delete them once you know what you're doing, but they should serve as a guide
--     for when you are first encountering a few different constructs in your Neovim config.
--
-- If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.
--
-- I hope you enjoy your Neovim journey,
-- - TJ
--
-- P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options, basic keymaps, basic autocmds
-- ============================================================
do
    require 'options'
end

-- ============================================================
-- SECTION 2: KEYMAPS
-- basic keymaps
-- ============================================================
do
    -- Diagnostic Config & Keymaps
    --  See `:help vim.diagnostic.Opts`
    vim.diagnostic.config {
        update_in_insert = false,
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = { min = vim.diagnostic.severity.WARN } },

        -- Can switch between these as you prefer
        virtual_text = true, -- Text shows up at the end of the line
        virtual_lines = false, -- Text shows up underneath the line, with virtual lines

        -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
        jump = {
            on_jump = function(_, bufnr)
                vim.diagnostic.open_float {
                    bufnr = bufnr,
                    scope = 'cursor',
                    focus = false,
                }
            end,
        },
    }

    -- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
    -- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
    -- is not what someone will guess without a bit more experience.
    --
    -- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
    -- or just use <C-\><C-n> to exit terminal mode
    vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

    --
    --  See `:help wincmd` for a list of all window commands
    vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
    vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
    vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
    vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

    -- [[ Basic Autocommands ]]
    --  See `:help lua-guide-autocommands`

    -- Highlight when yanking (copying) text
    --  Try it with `yap` in normal mode
    --  See `:help vim.hl.on_yank()`
    vim.api.nvim_create_autocmd('TextYankPost', {
        desc = 'Highlight when yanking (copying) text',
        group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
        callback = function() vim.hl.on_yank() end,
    })
end

-- ============================================================
-- SECTION 3: PLUGIN MANAGER INTRO
-- vim.pack intro, build hooks
-- ============================================================
do
    -- [[ Intro to `vim.pack` ]]
    -- `vim.pack` is a new plugin manager built into Neovim,
    --  which provides a Lua interface for installing and managing plugins.
    --
    --  See `:help vim.pack`, `:help vim.pack-examples` or the
    --  excellent blog post from the creator of vim.pack and mini.nvim:
    --  https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack
    --
    --  To inspect plugin state and pending updates, run
    --    :lua vim.pack.update(nil, { offline = true })
    --
    --  To update plugins, run
    --    :lua vim.pack.update()
    --
    --
    --  Throughout the rest of the config there will be examples
    --  of how to install and configure plugins using `vim.pack`.
    --
    --  In this section we set up some autocommands to run build
    --  steps for certain plugins after they are installed or updated.

    local function run_build(name, cmd, cwd)
        local result = vim.system(cmd, { cwd = cwd }):wait()
        if result.code ~= 0 then
            local stderr = result.stderr or ''
            local stdout = result.stdout or ''
            local output = stderr ~= '' and stderr or stdout
            if output == '' then output = 'No output from build command.' end
            vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
        end
    end

    -- This autocommand runs after a plugin is installed or updated and
    --  runs the appropriate build command for that plugin if necessary.
    --
    -- See `:help vim.pack-events`
    vim.api.nvim_create_autocmd('PackChanged', {
        callback = function(ev)
            local name = ev.data.spec.name
            local kind = ev.data.kind
            if kind ~= 'install' and kind ~= 'update' then return end

            if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
                run_build(name, { 'make' }, ev.data.path)
                return
            end

            if name == 'LuaSnip' then
                if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then
                    run_build(name, { 'make', 'install_jsregexp' }, ev.data.path)
                end
                return
            end

            if name == 'nvim-treesitter' then
                if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
                vim.cmd 'TSUpdate'
                return
            end
        end,
    })
end

---Because most plugins are hosted on GitHub, you can use the helper
---function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

-- ============================================================
-- SECTION 4: UI / CORE UX PLUGINS
-- guess-indent, gitsigns, which-key, colorscheme, todo-comments, mini modules
-- ============================================================
do
    -- [[ Installing and Configuring Plugins ]]
    --
    -- To install a plugin simply call `vim.pack.add` with its git url.
    -- This will download the default branch of the plugin, which will usually be `main` or `master`
    -- You can also have more advanced specs, which we will talk about later.
    --
    -- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
    --
    -- For example, lets say we want to install `guess-indent.nvim` - a plugin for
    -- automatically detecting and setting the indentation.
    --
    -- We first install it from https://github.com/NMAC427/guess-indent.nvim
    -- and then call its `setup()` function to start it with default settings.
    vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
    require('guess-indent').setup {}

    -- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
    --
    -- See `:help gitsigns` to understand what each configuration key does.
    -- Adds git related signs to the gutter, as well as utilities for managing changes
    vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
    require('gitsigns').setup {
        signs = {
            add = { text = '+' }, ---@diagnostic disable-line: missing-fields
            change = { text = '~' }, ---@diagnostic disable-line: missing-fields
            delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
            topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
            changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
        },
    }

    -- Useful plugin to show you pending keybinds.

    -- [[ Colorscheme ]]
    -- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command under that to load whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    vim.pack.add { gh 'eldritch-theme/eldritch.nvim' }
    ---@diagnostic disable-next-line: missing-fields
    require('eldritch').setup {
        transparent = true,
        on_highlights = function(highlights, colors)
            -- Change the foreground color (fg) for a specific semantic token
            -- Example: Change variables to a custom shade of blue
            highlights['@lsp.type.variable'] = { fg = '#7aa2f7' }

            -- Example: Change function calls to orange
            highlights['@lsp.type.function'] = { fg = '#ff9e64' }
            -- Ensure Keywords remain consistent
            highlights['Keyword'] = { fg = colors.magenta }

            -- 3. If you want to refine the specific LSP modifiers
            -- These currently link to @lsp, which might be a neutral color
            highlights['@lsp.mod.crateRoot.rust'] = { fg = colors.magenta }
        end,
    }
    vim.cmd.colorscheme 'eldritch-dark'
end

do
    vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
        callback = function(event)
            -- NOTE: Remember that Lua is a real programming language, and as such it is possible
            -- to define small helper and utility functions so you don't have to repeat yourself.
            --
            -- In this case, we create a function that lets us more easily define mappings specific
            -- for LSP related items. It sets the mode, buffer and description for us each time.
            local map = function(keys, func, desc, mode)
                mode = mode or 'n'
                vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
            end

            -- Rename the variable under your cursor.
            --  Most Language Servers support renaming across files, etc.
            map('<leader>ra', '<cmd>Lspsaga rename<CR>', '[G]oto [R]e[n]ame')
            map('<leader>lf', '<cmd>Lspsaga finder<CR>', 'LSPsaga finder')
            -- Lspsaga Hover Doc (with crates.nvim fallback flat condition)
            map('K', function()
                if vim.fn.expand '%:t' == 'Cargo.toml' then return require('crates').show_popup() end

                vim.cmd 'Lspsaga hover_doc'
            end, 'Hover Documentation')

            -- Execute a code action (Rustaceanvim vs Lspsaga)
            map('<leader>ca', '<cmd>Lspsaga code_action<CR>', 'Code Action', { 'n', 'x' })

            -- Goto Declaration (Standard fallback)
            -- WARN: This is not Goto Definition, this is Goto Declaration.
            --  For example, in C this would take you to the header.
            map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

            map('grd', vim.lsp.buf.definition, '[G]oto Definition')

            -- The following two autocommands are used to highlight references of the
            -- word under your cursor when your cursor rests there for a little while.
            --    See `:help CursorHold` for information about when this is executed
            --
            -- When you move your cursor, the highlights will be cleared (the second autocommand).
            local client = vim.lsp.get_client_by_id(event.data.client_id)
            if client and client:supports_method('textDocument/documentHighlight', event.buf) then
                local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })

                vim.api.nvim_create_autocmd('LspDetach', {
                    group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
                    callback = function(event2)
                        vim.lsp.buf.clear_references()
                        vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
                    end,
                })
            end

            -- The following code creates a keymap to toggle inlay hints in your
            -- code, if the language server you are using supports them
            --
            -- This may be unwanted, since they displace some of your code
            if client and client:supports_method('textDocument/inlayHint', event.buf) then
                map(
                    '<leader>th',
                    function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end,
                    '[T]oggle Inlay [H]ints'
                )
            end
        end,
    })
end
-- ============================================================
-- SECTION 10: OPTIONAL EXAMPLES / NEXT STEPS
-- kickstart.plugins.* examples
-- ============================================================
do
    -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
    -- init.lua. If you want these files, they are in the repository, so you can just download them and
    -- place them in the correct locations.

    -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
    --
    --
    -- require 'kickstart.plugins.debug'
    -- require 'kickstart.plugins.indent_line'
    require 'kickstart.plugins.lint'
    require 'kickstart.plugins.gitsigns' -- adds gitsigns recommended keymaps

    -- NOTE: You can add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
    --
    --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
    require 'custom.plugins'
    require 'kickstart.plugins.autopairs'

    vim.api.nvim_create_autocmd('VimEnter', {
        callback = function() vim.cmd 'packadd nvim.undotree' end,
    })
end

require 'autocmd'
vim.schedule(function() require 'mappings' end)
-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
