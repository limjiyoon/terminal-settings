local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local uv = vim.uv or vim.loop -- (undefined field fs_stat 오류 해결)
local opt = vim.opt
local keymap = vim.keymap.set

if not uv.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
    })
end
opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- UI & Theme
    { "navarasu/onedark.nvim", priority = 1000, config = function()
        require('onedark').load()
    end },
    { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
    { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
    { "ryanoasis/vim-devicons" },
    { "yggdroot/indentline" },
    { "mhinz/vim-startify" },
    { "whatyouhide/vim-lengthmatters" },

    -- Navigation
    { "scrooloose/nerdtree", cmd = "NERDTreeToggle" },
    { "nvim-tree/nvim-tree.lua", opts = {} },
    { "majutsushi/tagbar" },
    { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
    { "jremmen/vim-ripgrep" },
    { "vim-scripts/mru.vim" },
    { "liuchengxu/vim-clap" },

    -- Editing
    {"lewis6991/gitsigns.nvim", opts = {} },
    { "junegunn/vim-easy-align" },
    { "tpope/vim-surround" },
    { "numToStr/Comment.nvim", opts = {} },
    { "tpope/vim-repeat" },
    { "chun-yang/auto-pairs" },
    { "terryma/vim-multiple-cursors" },
    { "Konfekt/FastFold" },

    -- Coding
    { "neoclide/coc.nvim", branch = "release" },
    { "github/copilot.vim" },
    { "mechatroner/rainbow_csv" },
    { "hynek/vim-python-pep8-indent" },
    { "junegunn/vim-github-dashboard" },
    {
        "mason-org/mason.nvim",
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗"
                }
            }
        }
    },
})

-- ========================================================================== --
-- 6. 플러그인 세부 설정
-- ========================================================================== --
-- 1. Lualine (Airline 대체: 성능 및 가독성 향상)
require('lualine').setup({
    options = {
        theme = 'onedark',
        section_separators = '',
        component_separators = '|',
        disabled_filetypes = { 'NvimTree', 'packer' },
    },
    sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {'encoding', 'fileformat', 'filetype'},
        lualine_y = {'progress'},
        lualine_z = {'location'}
    },
    tabline = {
        lualine_a = {{'buffers', show_filename_only = true, hide_filename_extension = false}},
    }
})

-- 2. EasyAlign (기존 매핑 유지)
keymap("n", "ga", "<Plug>(EasyAlign)")
keymap("x", "ga", "<Plug>(EasyAlign)")

-- 3. Github Dashboard (기존 설정 유지)
vim.g.github_dashboard = {
    username = "limjiyoon",
    password = "secret",
    position = "bottom",
    emoji = 0,
    open_command = "open"
}

-- 4. Nvim-Tree (NERDTree 대체)
require('nvim-tree').setup({
    view = { width = 30 },
    renderer = { group_empty = true, icons = { show = { file = true, folder = true } } }
})
keymap("n", "<Leader>nt", ":NvimTreeToggle<CR>", { desc = "Toggle Nvim-Tree" })

-- 5. Tagbar (기존 매핑 유지)
keymap("n", "<Leader>tb", ":TagbarToggle<CR>", { desc = "Toggle Tagbar" })

-- 6. Telescope (MRU 및 RipGrep 대체: 훨씬 빠르고 강력한 검색)
local builtin = require('telescope.builtin')
keymap('n', '<Leader>m', builtin.oldfiles, { desc = "Telescope MRU" })
keymap('n', '<Leader>rg', builtin.live_grep, { desc = "Telescope Live Grep" })
keymap('n', '<Leader>ff', builtin.find_files, { desc = "Telescope Find Files" })

-- 7. Comment.nvim (Commentary 대체: Lua 기반의 더 똑똑한 주석 처리)
require('Comment').setup()
keymap("n", "<C-/>", "gcc", { remap = true })
keymap("v", "<C-/>", "gc", { remap = true })

-- 8. LengthMatters (기존 설정 유지)
vim.g.lengthmatters_on_by_default = 0
keymap("n", "<Leader>lm", ":LengthmattersToggle<CR>", { desc = "Toggle LengthMatters" })

-- 9. Theme: Onedark (기존 오버라이드 유지)
require('onedark').setup({
    colors = {
        black = "#2F343F",
        purple = "#c594c5"
    }
})
vim.cmd("colorscheme onedark")
