-- Disable some built-in providers you likely don't need
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_matchit = 1
vim.g.loaded_matchparen = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_zipPlugin = 1

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.undofile = true

vim.opt.scrolloff = 15

vim.opt.virtualedit = "block"

vim.opt.inccommand = "split"

vim.opt.ignorecase = true

vim.opt.termguicolors = true

vim.g.mapleader = " "

vim.o.winborder = "single"
vim.o.pumborder = "rounded"

-- Limit ShaDa to keep startup fast
-- !: save global variables that start with an uppercase letter
-- '100: save marks for 100 files
-- <50: save 50 lines per register
-- s10: max 10kb per item
-- h: disable search highlighting on startup
vim.opt.shada = "!,'100,<50,s10,h"
