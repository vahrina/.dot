vim.cmd.packadd("packer.nvim")

require("packer").startup(function(use)
    use("wbthomason/packer.nvim")

    use({
        "nvim-telescope/telescope.nvim",
        requires = { "nvim-lua/plenary.nvim" },
    })

    use({
        "catppuccin/nvim",
        as = "catppuccin",
    })
end)
