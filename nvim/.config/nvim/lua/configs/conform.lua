local prettier_filetypes = {
    'javascript',
    'json',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'yaml',
    'markdown',
    'vue',
    'css',
    'html',
    'jsonc',
    'graphql',
}

-- Dynamically build the formatters_by_ft table
local prettier_ft = {}
for _, ft in ipairs(prettier_filetypes) do
    prettier_ft[ft] = { 'prettier' }
end

local options = {
    formatters_by_ft = {
        lua = { 'stylua' },
        python = { 'ruff_format' },
        c_cpp = { 'clang-format' },
        c = { 'clang_format' },
        cpp = { 'clang_format' },
        go = { 'goimports', 'gofumpt', 'golines' },
        sh = { 'shfmt' },
        prettier_ft,
    },

    formatters = {
        ['clang-format'] = {
            prepend_args = {
                '--style={ IndentWidth: 4, \
                TabWidth: 4, \
                UseTab: Never, \
                ColumnLimit: 120, \
                AccessModifierOffset: 0,\
                IndentAccessModifiers: true, \
                PackConstructorInitializers: Never, \
                SortIncludes: false, \
                AlignArrayOfStructures: None, \
                AlignAfterOpenBracket: BlockIndent, \
                Cpp11BracedListStyle: true, \
                BinPackArguments: true, \
                BinPackParameters: true, \
                DerivePointerAlignment: false,\
                AllowShortFunctionsOnASingleLine: None,\
                PointerAlignment: Left }',
            },
        },
        ['stylua'] = {
            prepend_args = {
                '--column-width',
                '120',
                '--line-endings',
                'Unix',
                '--indent-type',
                'Spaces',
                '--indent-width',
                '4',
                '--quote-style',
                'ForceSingle',
            },
        },
        ['prettier'] = {
            prepend_args = {
                '--single-qoutes',
                '--jsx-single-qoute',
                '--trailing-comma',
                'all',
            },
        },
        ['golines'] = {
            prepend_args = { '--max-len=100' },
        },
    },

    format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
    },
}

require('conform').setup(options)
