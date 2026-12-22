vim.pack.add({ "https://github.com/ellisonleao/gruvbox.nvim" })

require("gruvbox").setup({
    italic = {
        strings = false,
        comments = false,
        folds = false
    }
})
vim.cmd.colorscheme("gruvbox")
