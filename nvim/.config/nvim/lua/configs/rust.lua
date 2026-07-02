local M = {}

-- Change this to just return the table. Do not set vim.g.rustaceanvim directly here!

M.setup = function()
    local mason_registry = require 'mason-registry'
    local codelldb = mason_registry.get_package 'codelldb'
    local extension_path = require('mason.settings').current.install_root_dir .. '/extensions/'
    local codelldb_path = extension_path .. 'adapter/codelldb'
    local liblldb_path = extension_path .. 'lldb/lib/liblldb.so'

    local cfg = require 'rustaceanvim.config'

    return {
        dap = {
            adapter = cfg.get_codelldb_adapter(codelldb_path, liblldb_path),
        },
        server = {
            default_settings = {
                ['rust-analyzer'] = {
                    check = {
                        command = 'clippy',
                    },
                    checkOnSave = {
                        command = 'clippy',
                        enable = true,
                    },
                },
            },
            -- Note: I moved on_attach INSIDE the server table.
            -- rustaceanvim expects it here, not at the root!
            on_attach = function(client, _)
                client.server_capabilities.semanticTokensProvider = nil
            end,
        },
    }
end

return M
