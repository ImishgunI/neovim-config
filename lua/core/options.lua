vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.numberwidth = 4
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.cursorline = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.list = true
vim.opt.listchars = {
    tab = "» ",
    trail = ".",
}
vim.opt.clipboard = "unnamedplus"
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.completeopt = {
    "menu",
    "noselect",
    "noinsert",
    "preview",
}
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.showcmd = true
--[[ vim.opt.spell = true
vim.opt.spelllang {
    "en",
    "ru",
}
]]--
vim.cmd("syntax on")

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.g.neovide_cursor_vfx_mode = "railgun"
