-- default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

-- leave in various ways, why would you though?
map("i", "<C-c>", "<Esc>")
map("i", "jk", "<Esc>")

-- diffs
map("n", "<leader>go", function()
	require("mini.diff").toggle_overlay(0)
end)
