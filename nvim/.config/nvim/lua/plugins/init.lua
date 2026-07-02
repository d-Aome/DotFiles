return {
    { 'wakatime/vim-wakatime',         event = 'VeryLazy' },
    -- ========================================================================== --
    --                              LSP CONFIGURATION                             --ini
    --          Servers: clangd, rust_analyzer, ts_ls, lua_ls & Mason Setup       --
    -- ========================================================================== --
    {
        'neovim/nvim-lspconfig',
        event = { 'BufReadPre', 'BufNewFile' },
        config = function()
            require('nvchad.configs.lspconfig').defaults()
            require 'configs.lspconfig'
        end,
    },
    {
        'williamboman/mason-lspconfig.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = { 'nvim-lspconfig' },
        config = function()
            require 'configs.mason-lspconfig'
        end,
    },
    {
        'folke/lazydev.nvim',
        ft = 'lua', -- only load on lua files
        opts = {
            library = {
                -- See the configuration section for more details
                -- Load luvit types when the `vim.uv` word is found
                { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
            },
        },
    },
    --
    { import = 'nvchad.blink.lazyspec' },
    {
        'nvimdev/lspsaga.nvim',
        config = function()
            require('lspsaga').setup {}
        end,
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-tree/nvim-web-devicons',
        },
    },
    {
        'saghen/blink.compat',
        version = '2.*',
        lazy = true,
        -- make sure to set opts so that lazy.nvim calls blink.compat's setup
        opts = {},
    },
    {
        'Saghen/blink.cmp',
        dependencies = { { 'Fildo7525/pretty_hover', opts = require 'configs.pretty-hover' } },
        opts = require 'configs.blink',
    },
    { 'nvim-tree/nvim-tree.lua', enabled = false },
    {
        'mrcjkb/rustaceanvim',
        lazy = false, -- Keep this false!
        keys = {
            { '<leader>ec', '<cmd>RustLsp explainError cycle<CR>', desc = ' Explain Error (Cycle)' },
        },
        init = function()
            -- By passing a function here, rustaceanvim will silently wait.
            -- When you finally open a .rs file, it will call this function,
            -- which loads mason-registry and returns your config table!
            vim.g.rustaceanvim = function()
                return require('configs.rust').setup()
            end
        end,
    },
    {
        'saecki/crates.nvim',
        ft = { 'toml' },
        tag = 'stable',
        config = function()
            require 'configs.crates'
        end,
    },

    -- ========================================================================== --
    --                                 TREESITTER                                 --
    --             Syntax Highlighting, Indentation & Language Parsers            --
    -- ========================================================================== --
    {
        'nvim-treesitter/nvim-treesitter',
        dependencies = {
            'HiPhish/rainbow-delimiters.nvim',
            { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'main', lazy = true },
        },
        branch = 'main',
        build = ':TSUpdate',
        lazy = false,
        event = { 'BufReadPost', 'BufNewFile' },
        opts = require('configs.treesitter').opts,
        config = require('configs.treesitter').setup,
    },
    {
        'HiPhish/rainbow-delimiters.nvim',
        event = 'BufReadPost',
        config = function()
            require 'configs.rainbow'
        end,
    },
    {
        'MeanderingProgrammer/render-markdown.nvim',
        lazy = true,
        ft = { 'markdown', 'codecompanion', 'Avante' },
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you use the mini.nvim suite
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {
            latex = {
                enabled = true,
                converter = 'latex2text',
            },
            win_options = {
                conceallevel = { default = 3, rendered = 3 },
                wrap = { default = true, rendered = true },
                -- Add these to improve Java/Rust doc readability:
                linebreak = { default = true, rendered = true },
                breakindent = { default = true, rendered = true },
            },
        },
    },
    -- ========================================================================== --
    --                                  NONE-LS                                   --
    --                   LSP Bridge, Formatting & Code Actions                    --
    -- ========================================================================== --
    {
        'nvimtools/none-ls.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = {
            'nvim-lua/plenary.nvim',
            'jay-babu/mason-null-ls.nvim',
        },
        config = function()
            require('configs.none-ls').core()
            vim.diagnostic.config { virtual_text = false }

            -- Native Neovim autocommands to trigger the built-in formatters lazily!
            -- These don't require external plugins, so we map them directly here.
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { 'python' },
                callback = function()
                    require('configs.none-ls').python()
                end,
            })
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { 'c', 'cpp' },
                callback = function()
                    require('configs.none-ls').cpp()
                end,
            })
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { 'go' },
                callback = function()
                    require('configs.none-ls').go()
                end,
            })
        end,
    },

    -- 2. Lua Linters (Loads ONLY on .lua files)
    {
        'gbprod/none-ls-luacheck.nvim',
        ft = 'lua',
        dependencies = 'nvimtools/none-ls.nvim',
        config = function()
            require('configs.none-ls').lua()
        end,
    },

    -- 3. Shell Linters (Loads ONLY on .sh files)
    {
        'gbprod/none-ls-shellcheck.nvim',
        ft = 'sh',
        dependencies = 'nvimtools/none-ls.nvim',
        config = function()
            require('configs.none-ls').sh()
        end,
    },

    -- 4. Web Linters (Loads ONLY on JS/TS/Web files)
    {
        'nvimtools/none-ls-extras.nvim',
        ft = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue', 'json', 'css', 'html' },
        dependencies = 'nvimtools/none-ls.nvim',
        config = function()
            require('configs.none-ls').web()
        end,
    },
    -- ========================================================================== --
    --                                  UTILITIES                                 --
    --                     Workflow Enhancements & Helper Tools                   --
    -- ========================================================================== --
    {
        'folke/which-key.nvim',
        event = 'VeryLazy',
        keys = { '<leader>', '<c-w>', '"', '\'', '`', 'c', 'v', 'g' },
        cmd = 'WhichKey',
        opts = function()
            dofile(vim.g.base46_cache .. 'whichkey')
            return {}
        end,
    },
    {
        'Civitasv/cmake-tools.nvim',
        ft = { 'c', 'cpp', 'objc', 'objcpp', 'cmake' },
        dependencies = {
            'nvim-lua/plenary.nvim',
            'stevearc/overseer.nvim',
        },
        config = function()
            local cmake_config = require 'configs.cmake-tools'
            require('cmake-tools').setup(cmake_config.get_opts())
        end,
    },
    {
        'nvim-java/nvim-java',
        ft = 'java',
        config = function()
            require('java').setup()
            vim.lsp.enable 'jdtls'
        end,
    },
    -- {
    --     'ThePrimeagen/refactoring.nvim',
    --     dependencies = {
    --         'nvim-lua/plenary.nvim',
    --         'nvim-treesitter/nvim-treesitter',
    --     },
    --     lazy = false,
    --     opts = {},
    --     config = function()
    --         require('refactoring').setup()
    --     end,
    -- },
    {
        'nvim-telescope/telescope.nvim',
        event = 'VeryLazy',
        cmd = 'Telescope',
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        keys = require('configs.telescope').keys,
        opts = function()
            return require('configs.telescope').opts
        end,
        config = function(_, opts)
            local telescope = require 'telescope'

            -- 1. Apply the options from your configs/telescope.lua file
            telescope.setup(opts)

            -- 2. Load the compiled fzf extension
            telescope.load_extension 'fzf'

            -- (Optional) If you want to ensure your other extensions load too:
            for _, ext in ipairs(opts.extensions_list or {}) do
                telescope.load_extension(ext)
            end
        end,
    },
    {
        'stevearc/oil.nvim',
        dependencies = { 'benomahony/oil-git.nvim' }, -- Added from your init.lua
        cmd = 'Oil',                                  -- Matches your original config
        opts = require 'configs.oil',
        config = function(_, opts)
            ---@diagnostic disable-next-line: different-requires
            require('oil').setup(opts)
        end,
    },
    {
        'sindrets/diffview.nvim',
        cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewToggleFiles', 'DiffviewFocusFiles' },
    },
    {
        'NeoGitOrg/neogit',
        lazy = true,
        dependencies = {
            'nvim-lua/plenary.nvim',
            'sindrets/diffview.nvim',
            'nvim-telescope/telescope.nvim',
        },
        cmd = 'Neogit',
        keys = {
            keys = {},
        },
    },
    {
        'tpope/vim-fugitive',
        cmd = { 'G', 'Git' },
    },
    {
        'christoomey/vim-tmux-navigator',
        cmd = {
            'TmuxNavigateLeft',
            'TmuxNavigateDown',
            'TmuxNavigateUp',
            'TmuxNavigateRight',
            'TmuxNavigatePrevious',
            'TmuxNavigatorProcessList',
        },
    },
    {
        'ThePrimeagen/harpoon',
        branch = 'harpoon2',
        dependencies = { 'nvim-lua/plenary.nvim', 'nvim-telescope/telescope.nvim' },
        keys = require 'configs.harpoon',
        config = function()
            local harpoon = require 'harpoon'
            harpoon:setup {
                settings = {
                    save_on_toggle = true,
                    sync_on_ui_close = true,
                },
            }
        end,
    },
    {
        'danymat/neogen',
        dependencies = { 'nvim-treesitter/nvim-treesitter' },
        config = true, -- Runs require('neogen').setup()
        keys = { { '<leader>nf', '<cmd>Neogen<cr>', desc = 'Generate Docs' } },
    },
    {
        'nvim-mini/mini.nvim',
        event = 'VeryLazy',
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-treesitter/nvim-treesitter-textobjects',
        },
        version = false,
        config = function()
            require 'configs.mini'
        end,
    },
    {
        'stevearc/overseer.nvim',
        event = 'VeryLazy',
        ---@module 'overseer'
        ---@type overseer.SetupOpts
        opts = {},
        config = function(_)
            require('overseer').setup()
            require 'configs.overseer-templates'
        end,
    },

    -- 1. Main DAP Engine (Loads ONLY when you press a debug key)
    {
        'mfussenegger/nvim-dap',
        event = 'VeryLazy',
        keys = require('configs.dap').keys,
        dependencies = {
            {
                'igorlfs/nvim-dap-view',
                opts = {},
            },
            'williamboman/mason.nvim',
            'jay-babu/mason-nvim-dap.nvim',
        },
        config = function()
            require('configs.dap').core()
        end,
    },

    -- 2. Python DAP (Loads ONLY on .py files)
    {
        'mfussenegger/nvim-dap-python',
        ft = 'python',
        dependencies = 'mfussenegger/nvim-dap',
        config = function()
            require('configs.dap').python()
        end,
    },

    -- 3. Go DAP (Loads ONLY on .go files)
    {
        'leoluz/nvim-dap-go',
        ft = 'go',
        dependencies = 'mfussenegger/nvim-dap',
        config = function()
            require('configs.dap').go()
        end,
    },

    -- 4. JS/TS DAP (Loads ONLY on JS/TS files)
    {
        'mxsdev/nvim-dap-vscode-js',
        ft = { 'typescript', 'javascript', 'typescriptreact', 'javascriptreact' },
        dependencies = 'mfussenegger/nvim-dap',
        config = function()
            require('configs.dap').javascript()
        end,
    },
    {
        'mxsdev/nvim-dap-vscode-js',
        dependencies = {
            'mfussenegger/nvim-dap',
        },
    },
    {
        'nmac427/guess-indent.nvim',
        event = 'VeryLazy',
        config = function()
            require 'configs.guess-indent'
        end,
    },
    -- ========================================================================== --
    --                               USER INTERFACE                               --
    --          Themes (TokyoNight), Icons, Status Line & Transparency            --
    -- ========================================================================== --
    {
        'folke/todo-comments.nvim',
        event = { 'BufReadPost', 'BufNewFile' },
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = require 'configs.todo-comments',
        config = function(_, opts)
            require('todo-comments').setup(opts)
        end,
    },
    {
        'folke/trouble.nvim',
        opts = {}, -- for default options, refer to the configuration section for custom setup.
        cmd = 'Trouble',
    },
    {
        'folke/noice.nvim',
        event = 'VeryLazy',
        dependencies = {
            'MunifTanjim/nui.nvim',
            {
                'rcarriga/nvim-notify',
                config = require('configs.noice').notify_config,
            },
        },
        opts = function()
            return require('configs.noice').noice_opts
        end,
    },
    {
        'rachartier/tiny-inline-diagnostic.nvim',
        lazy = false,
        priority = 1000,
        opts = require('configs.tiny').opts,
        config = function(_, opts)
            require('tiny-inline-diagnostic').setup(opts)
            vim.diagnostic.config { virtual_text = false } -- Disable Neovim's default virtual text diagnostics
        end,
    },
    {
        'Chaitanyabsprip/fastaction.nvim',
        ---@type FastActionConfig
        opts = {},
    },
}
