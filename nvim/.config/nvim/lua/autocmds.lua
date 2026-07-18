require 'nvchad.autocmds'

-- lua/init.lua

vim.api.nvim_create_autocmd({ 'RecordingEnter', 'RecordingLeave' }, {
    callback = function()
        -- Force a redraw of the statusline immediately
        vim.cmd 'redrawstatus'
    end,
})

local ibl_group = vim.api.nvim_create_augroup('IBLInsertBlock', { clear = true })

vim.api.nvim_create_autocmd('InsertEnter', {
    group = ibl_group,
    callback = function()
        -- Only run if the buffer has a filetype and isn't a special buftype
        local ft = vim.bo.filetype
        local bt = vim.bo.buftype
        if ft ~= '' and bt == '' then
            pcall(vim.cmd, 'IBLDisable')
        end
    end,
})

vim.api.nvim_create_autocmd('InsertLeave', {
    group = ibl_group,
    callback = function()
        local ft = vim.bo.filetype
        local bt = vim.bo.buftype
        if ft ~= '' and bt == '' then
            pcall(vim.cmd, 'IBLEnable')
        end
    end,
})

vim.cmd.cnoreabbrev 'OS OverseerShell'
-- Only apply to specific filetypes or your own code files
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'c', 'cpp', 'rust', 'go', 'python', 'lua', 'javascript', 'typescript' },
    callback = function()
        vim.opt_local.formatoptions:remove { 'c', 'r', 'o' }
    end,
})
