require("vah.remap")
require("vah.packer")

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.wrap = true
opt.linebreak = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.colorcolumn = "100"
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.undofile = true
opt.list = false
vim.g.clipboard = {
    name = "win32yank",
    copy = {
        ["+"] = {"win32yank.exe", "-i", "--crlf"},
        ["*"] = {"win32yank.exe", "-i", "--crlf"},
    },
    paste = {
        ["+"] = {"win32yank.exe", "-o", "--lf"},
        ["*"] = {"win32yank.exe", "-o", "--lf"},
    },
    cache_enabled = 0,
}
