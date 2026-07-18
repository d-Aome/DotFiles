require 'nvchad.autocmds'

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'help', 'man', 'markdown' },
    group = vim.api.nvim_create_augroup('OpaqueManHelp', { clear = true }),
    callback = function()
        -- 1. Disable pseudo-transparency (for floating windows)
        vim.opt_local.winblend = 0

        -- 2. Force a background color
        -- If your theme clears the background, this maps the local 'Normal'
        -- group to 'NormalFloat' (which usually retains a background color).
        -- You can also change 'NormalFloat' to 'Pmenu' or 'StatusLine' if preferred.aute
        vim.opt_local.winhighlight = 'Normal:NormalFloat'
    end,
})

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
vim.cmd [[autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o]]
