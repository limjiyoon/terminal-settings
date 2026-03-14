-- Minimal configuration for VSCode Neovim extension
-- Only load plugins that enhance text editing without conflicting with VSCode

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local uv = vim.uv or vim.loop

if not uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

local keymap = vim.keymap.set

require("lazy").setup({
  -- Text manipulation plugins that work well in VSCode
  { "tpope/vim-surround" },
  { "tpope/vim-repeat" },
  { "numToStr/Comment.nvim", opts = {} },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {
      modes = {
        char = { enabled = false },
      },
    },
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
    },
  },
}, {
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin",
      },
    },
  },
})

-- Comment.nvim setup
require('Comment').setup()

-- VSCode-specific keymaps using VSCode commands
local vscode = require('vscode')

-- File navigation
keymap("n", "<leader>ff", function() vscode.action('workbench.action.quickOpen') end)
keymap("n", "<leader>fg", function() vscode.action('workbench.action.findInFiles') end)
keymap("n", "<leader>e", function() vscode.action('workbench.view.explorer') end)

-- Code actions
keymap("n", "gr", function() vscode.action('editor.action.goToReferences') end)
keymap("n", "gd", function() vscode.action('editor.action.revealDefinition') end)
keymap("n", "gD", function() vscode.action('editor.action.peekDefinition') end)
keymap("n", "gi", function() vscode.action('editor.action.goToImplementation') end)
keymap("n", "K", function() vscode.action('editor.action.showHover') end)
keymap("n", "<leader>ca", function() vscode.action('editor.action.quickFix') end)
keymap("n", "<leader>rn", function() vscode.action('editor.action.rename') end)

-- Window/tab management
keymap("n", "<C-h>", function() vscode.action('workbench.action.focusLeftGroup') end)
keymap("n", "<C-j>", function() vscode.action('workbench.action.focusBelowGroup') end)
keymap("n", "<C-k>", function() vscode.action('workbench.action.focusAboveGroup') end)
keymap("n", "<C-l>", function() vscode.action('workbench.action.focusRightGroup') end)

-- Buffer/tab navigation
keymap("n", "<leader>,", function() vscode.action('workbench.action.showAllEditors') end)
keymap("n", "[b", function() vscode.action('workbench.action.previousEditor') end)
keymap("n", "]b", function() vscode.action('workbench.action.nextEditor') end)

-- Git
keymap("n", "<leader>gs", function() vscode.action('workbench.view.scm') end)
keymap("n", "<leader>gf", function() vscode.action('gitlens.toggleFileBlame') end)

-- Diagnostics
keymap("n", "<leader>xx", function() vscode.action('workbench.actions.view.problems') end)
keymap("n", "[d", function() vscode.action('editor.action.marker.prev') end)
keymap("n", "]d", function() vscode.action('editor.action.marker.next') end)

-- Commenting (works with Comment.nvim, but also map to VSCode)
keymap("n", "<C-/>", "gcc", { remap = true })
keymap("v", "<C-/>", "gc", { remap = true })

-- Format
keymap("n", "<leader>cf", function() vscode.action('editor.action.formatDocument') end)
keymap("v", "<leader>cf", function() vscode.action('editor.action.formatSelection') end)

-- Toggle sidebar
keymap("n", "<leader>b", function() vscode.action('workbench.action.toggleSidebarVisibility') end)

-- Command palette
keymap("n", "<leader>:", function() vscode.action('workbench.action.showCommands') end)
