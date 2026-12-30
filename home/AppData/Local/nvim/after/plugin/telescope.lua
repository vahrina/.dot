local builtin = require("telescope.builtin")

local opts = { noremap = true, silent = true }
local map = vim.keymap.set

map("n", "<leader><leader>", builtin.find_files)
map("n", "<leader>fb", builtin.buffers)
map("n", "<leader>/", require("telescope.builtin").live_grep)
