vim.loader.enable()
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")

vim.lsp.inlay_hint.enable(true)
