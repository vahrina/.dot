vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- lazyvim-alike, except its not a sidebar
map("n", "<leader>e", function()
    if vim.bo.filetype == "netrw" then
        vim.cmd("Rex")
    else
        vim.cmd("Ex")
    end
end)

-- saving & quitting
map({"n", "i", "v"}, "<C-s>", "<cmd>w<cr>")
map("n", "<leader>q", "<cmd>quit<cr>")

-- leave in various ways, why would you though?
map("i", "jk", "<Esc>")
map("i", "<C-c>", "<Esc>")

-- buffers
map("n", "<S-l>", "<cmd>bnext<cr>")
map("n", "<S-h>", "<cmd>bprevious<cr>")
map("n", "<leader>bd", "<cmd>bdelete<cr>")
