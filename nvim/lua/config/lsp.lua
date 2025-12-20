vim.lsp.config('ty', {
    cmd = { 'ty', 'server' },
    filetypes = { 'python' },
    settings = {
        ty = {
        },
    },
})
vim.lsp.enable('ty')

