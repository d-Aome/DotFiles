-- Enable faster startup by caching compiled Lua modules
vim.loader.enable()

-- Set aliases for options
local o = vim.o
local g = vim.g
local opt = vim.opt

-- Leader keys (Must happen before plugins are loaded)
g.mapleader = ' '
g.maplocalleader = ' '

-- ========================================== --
-- UI & Appearance
-- ========================================== --
g.have_nerd_font = true
g.loaded_matchparen = 1
o.termguicolors = true
o.laststatus = 3
o.showmode = false
o.showcmd = false
o.cursorline = true
o.signcolumn = 'yes'
opt.conceallevel = 2
-- Display whitespace characters
o.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- ========================================== --
-- Editor Behavior
-- ========================================== --
o.number = true
o.relativenumber = true
o.mouse = 'a'
o.breakindent = true
o.undofile = true
o.ignorecase = true
o.smartcase = true
o.updatetime = 250
o.timeoutlen = 150
o.splitright = true
o.splitbelow = true
o.inccommand = 'split'
o.scrolloff = 10
o.confirm = true

-- Folding
opt.foldmethod = 'manual'
opt.foldenable = false

-- ========================================== --
-- Tabs & Indentation
-- ========================================== --
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true

-- ========================================== --
-- System Integration
-- ========================================== --
-- Sync clipboard between OS and Neovim (Scheduled for faster startup)
vim.schedule(function() o.clipboard = 'unnamedplus' end)

-- Mason PATH injection (Ensures Mason binaries are available system-wide)
local is_windows = vim.fn.has 'win32' ~= 0
local sep = is_windows and '\\' or '/'
local delim = is_windows and ';' or ':'
vim.env.PATH = table.concat({ vim.fn.stdpath 'data', 'mason', 'bin' }, sep) .. delim .. vim.env.PATH
