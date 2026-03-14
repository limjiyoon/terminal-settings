-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap.set

-- Move cursor (Wrap 대응) [cite: 4]
keymap("n", "<C-h>", "<C-w>h")
keymap("n", "<C-j>", "<C-w>j")
keymap("n", "<C-k>", "<C-w>k")
keymap("n", "<C-l>", "<C-w>l")

keymap("t", "<C-h>", [[<C-\><C-n><C-w>h]])
keymap("t", "<C-j>", [[<C-\><C-n><C-w>j]])
keymap("t", "<C-k>", [[<C-\><C-n><C-w>k]])
keymap("t", "<C-l>", [[<C-\><C-n><C-w>l]])
keymap("t", "<ESC>", [[<C-\><C-n>]])

keymap("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
keymap("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
keymap("n", "gj", "j")
keymap("n", "gk", "k")

-- LSP
-- vim.api.nvim_create_autocmd('LspAttach', {
--     callback = function(ev)
--         local opts = { buffer = ev.buf }
--         keymap('n', 'gd', vim.lsp.buf.definition, opts)
--         keymap('n', 'gD', vim.lsp.buf.declaration, opts)
--         keymap('n', 'gi', vim.lsp.buf.implementation, opts)
--         keymap('n', 'gr', vim.lsp.buf.references, opts)
--         keymap('n', 'K', vim.lsp.buf.hover, opts)
--     end,
-- })

-- -- Open Config file
-- keymap("n", "<Leader>ev", ":e $MYVIMRC<CR>", { silent = true })
-- keymap("n", "<Leader>ez", ":e ~/.zshrc<CR>", { silent = true })
-- keymap("n", "<Leader>sv", ":source $MYVIMRC<CR>", { silent = true })
--
-- -- Run Python
-- keymap("n", "<Leader>pr", ":!python %<CR>")
-- keymap("n", "<Leader>pi", ":!python % < input<CR>")

