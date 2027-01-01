-- default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
vim.g.mapleader = " "

local o = vim.o
o.cursorline = true
o.expandtab = true
o.smartindent = true
o.shiftwidth = 2
o.tabstop = 2
o.number = true
o.relativenumber = true
o.termguicolors = true
o.cmdheight = 0
o.signcolumn = "yes"
o.wrap = true
o.undofile = true
o.swapfile = false
o.confirm = true
o.completeopt = "menuone,noselect,popup,fuzzy"
o.complete = "o,.,w,b"

local prov = vim.g
prov.loaded_node_provider = 0
prov.loaded_perl_provider = 0
prov.loaded_python3_provider = 0
