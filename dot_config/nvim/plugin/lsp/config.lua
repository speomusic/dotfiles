vim.pack.add({ 'https://github.com/neovim/nvim-lspconfig' })

vim.lsp.enable('pylsp')
vim.lsp.enable('sourcekit')

vim.diagnostic.enable(false)
