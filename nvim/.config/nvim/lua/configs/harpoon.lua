-- lua/mappings/harpoon_keys.lua
-- This file ONLY returns a table. It does not execute `require("harpoon")` at the root level,
-- which guarantees the plugin remains lazy-loaded until a key is pressed.

-- Custom Telescope Integration for Harpoon
-- This function sits dormant until called, preserving lazy loading!
local function toggle_telescope(harpoon_files)
    local file_paths = {}
    for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
    end
    require('telescope.pickers')
        .new({}, {
            prompt_title = 'Harpoon',
            finder = require('telescope.finders').new_table { results = file_paths },
            previewer = require('telescope.config').values.file_previewer {},
            sorter = require('telescope.config').values.generic_sorter {},
        })
        :find()
end

local M = {}

-- Initialize the base keys table
M.keys = {
    {
        '<leader>a',
        function()
            require('harpoon'):list():add()
        end,
        desc = 'Harpoon: Add File',
    },
    {
        '<leader>he',
        function()
            require('harpoon').ui:toggle_quick_menu(require('harpoon'):list())
        end,
        desc = 'Harpoon: Menu',
    },
    {
        '<leader>e',
        function()
            toggle_telescope(require('harpoon'):list())
        end,
        desc = 'Harpoon: Telescope Window',
    },
}

-- Programmatically add Navigation mappings (1-9)
for i = 1, 9 do
    table.insert(M.keys, {
        '<leader>' .. i,
        function()
            require('harpoon'):list():select(i)
        end,
        desc = 'Harpoon: Go to ' .. i,
    })
end

return M
