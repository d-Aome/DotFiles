local map = vim.keymap.set
local wk = require 'which-key'
wk.add {
    { '<leader>c', group = 'Code / LSP' },
    { '<leader>f', group = 'Find (Telescope)' },
    { '<leader>g', group = 'Git' },
    { '<leader>h', group = 'Harpoon' },
    { '<leader>n', group = 'Notes / Noice' },
    { '<leader>t', group = 'Toggle / Themes' },
    { '<leader>w', group = 'Window / WhichKey' },
    { '<leader>x', group = 'Diagnostics (Trouble)' },
}
-- ========================================================================== --
--                             CORE KEYBINDINGS                               --
-- ========================================================================== --
map('t', '<ESC>', '<C-\\><C-n>')
map('c', '<ESC>', '<C-c>')

-- -- File & Window Management --
map({ 'n', 'i', 'v' }, '<leader>s', '<cmd>w<cr>', { desc = 'Save file', silent = false })
map('n', '<leader>q', '<cmd>close<cr>', { desc = 'Window: Close' }) -- Changed from <leader>x to avoid conflict
map('n', 'Q', '<nop>', { desc = 'Disable Ex Mode' })

-- -- Navigation between Buffer's --
map('n', '<leader>nb', '<cmd>bn<CR>', { desc = 'Go to [N]ext [B]uffer' })
map('n', '<leader>pb', '<cmd>bp<CR>', { desc = 'Go to [P]revious [B]uffer' })

-- In init.lua
map('n', '\'', '`', { desc = 'Jump to exact mark position' })
-- -- Navigation & Centering --
map({ 'n', 'v' }, '<C-d>', '<C-d>zz', { desc = 'Jump Down Half Page (Center)' })
map({ 'n', 'v' }, '<C-u>', '<C-u>zz', { desc = 'Jump Up Half Page (Center)' })
map('n', 'n', 'nzzzv', { desc = 'Next Match (Center)' })
map('n', 'N', 'Nzzzv', { desc = 'Prev Match (Center)' })
-- -- Line Manipulation & Yanking --
map('n', 'Y', 'y$', { desc = 'Yank to end of line' })
map('n', 'J', 'mzJ`z', { desc = 'Join lines (keep cursor)' })
map('n', '<leader>o', 'o<ESC>', { desc = 'Insert line below' })
map('n', '<leader>O', 'O<ESC>', { desc = 'Insert line above' })

-- -- Visual Mode Moves (The Primeagen mappinngs) --
map('v', '<C-j>', ':m \'>+1<CR>gv=gv', { desc = 'Move Line Down' })
map('v', '<C-k>', ':m \'<-2<CR>gv=gv', { desc = 'Move Line Up' })
map('v', '<', '<gv', { desc = 'Indent Left' })
map('v', '>', '>gv', { desc = 'Indent Right' })
map('v', '<leader>p', '"_dP', { desc = 'Paste over selection (Keep clipboard)' })

-- -- Utility --
map('n', '<leader>n', '<cmd>nohlsearch<CR>', { silent = true, desc = 'Clear highlight' })
map('n', '<leader>/', 'gcc', { desc = 'Toggle Comment', remap = true })
map('v', '<leader>/', 'gc', { desc = 'Toggle Comment', remap = true })
map('n', '<leader>ut', '<cmd>Undotree<CR>', { desc = '[U]ndo[t]ree' })
