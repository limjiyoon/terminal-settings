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
    { "mhinz/vim-startify" },
    { "whatyouhide/vim-lengthmatters" },
    { "norcalli/nvim-colorizer.lua" },
    {
        'MeanderingProgrammer/render-markdown.nvim',
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },            -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {},
    },
    {
      "folke/snacks.nvim",
      -- priority = 1000,
      lazy = false,
      ---@type snacks.Config
      opts = {
          picker = {
              enabled = true,
              win = {
                  input = {
                      keys = {
                          ["<a-s>"] = { "flash", mode = { "n", "i" } },
                          ["s"] = { "flash" },
                      },
                  },
              },
              actions = {
                  flash = function(picker)
                      require("flash").jump({
                          pattern = "^",
                          label = { after = { 0, 0 } },
                          search = {
                              mode = "search",
                              exclude = {
                                  function(win)
                                      return vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "snacks_picker_list"
                                  end,
                              },
                          },
                          action = function(match)
                              local idx = picker.list:row2idx(match.pos[1])
                              picker.list:_move(idx, true, true)
                          end,
                      })
                  end,
              },
          },
        lazygit = { enabled = true },
        image = { enabled = true },
      },
      keys = {
        -- Top Pickers & Explorer
        { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
        { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
        { "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
        { "<leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },
        { "<leader>e", function() Snacks.explorer() end, desc = "File Explorer" },
        -- find
        { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
        { "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
        { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
        { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
        { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
        -- git
        { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
        { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
        { "<leader>gL", function() Snacks.picker.git_log_line() end, desc = "Git Log Line" },
        { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
        { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
        { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
        -- gh
        { "<leader>gi", function() Snacks.picker.gh_issue() end, desc = "GitHub Issues (open)" },
        { "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, desc = "GitHub Issues (all)" },
        { "<leader>gp", function() Snacks.picker.gh_pr() end, desc = "GitHub Pull Requests (open)" },
        { "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, desc = "GitHub Pull Requests (all)" },
        -- Grep
        { "<leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
        { "<leader>sB", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
        { "<leader>sg", function() Snacks.picker.grep() end, desc = "Grep" },
        { "<leader>sw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
        -- search
        { "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
        { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
        { "<leader>sh", function() Snacks.picker.help() end, desc = "Help Pages" },
        { "<leader>sH", function() Snacks.picker.highlights() end, desc = "Highlights" },
        { "<leader>sM", function() Snacks.picker.man() end, desc = "Man Pages" },
        { "<leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
        { "<leader>sR", function() Snacks.picker.resume() end, desc = "Resume" },
        { "<leader>su", function() Snacks.picker.undo() end, desc = "Undo History" },
        { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
         -- LSP
        { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
        { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
        { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
        { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
        { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
        { "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming" },
        { "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing" },
        { "<leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
      },
    },

    -- Navigation
    { "nvim-tree/nvim-tree.lua", opts = {} },
    -- { "majutsushi/tagbar" },
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
    {
      "hedyhli/outline.nvim",
      lazy = true,
      cmd = { "Outline", "OutlineOpen" },
      keys = { -- Example mapping to toggle outline
        { "<leader>tb", "<cmd>Outline<CR>", desc = "Toggle outline" },
      },
      opts = {},
    },
    {
      "folke/flash.nvim",
      event = "VeryLazy",
      ---@type Flash.Config
      opts = {
          modes = {
            char = {
              enabled = false,
              -- jump_labels = true,
          },
        },
      },
      keys = {
        { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
        { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      },
    },

    -- Editing
    {"lewis6991/gitsigns.nvim",
     opts = {},
     keys = {
       { "<leader>gf", function() require("gitsigns").blame_line() end, desc = "GitBlame line" },
     },
    },
    { "junegunn/vim-easy-align" },
    { "tpope/vim-surround" },
    { "numToStr/Comment.nvim", opts = {} },
    { "tpope/vim-repeat" },
    { "terryma/vim-multiple-cursors" },
    { "Konfekt/FastFold" },

    -- Coding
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
    {
    'windwp/nvim-autopairs',
    event = "InsertEnter",
    opts = {}
    },
    {
      'saghen/blink.cmp',
      -- optional: provides snippets for the snippet source
      dependencies = { 'rafamadriz/friendly-snippets' },

      -- use a release tag to download pre-built binaries
      version = '1.*',
      -- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
      -- build = 'cargo build --release',
      -- If you use nix, you can build from source using latest nightly rust with:
      -- build = 'nix run .#build-plugin',

      ---@module 'blink.cmp'
      ---@type blink.cmp.Config
      opts = {
        -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
        -- 'super-tab' for mappings similar to vscode (tab to accept)
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- All presets have the following mappings:
        -- C-space: Open menu or open docs if already open
        -- C-n/C-p or Up/Down: Select next/previous item
        -- C-e: Hide menu
        -- C-k: Toggle signature help (if signature.enabled = true)
        --
        -- See :h blink-cmp-config-keymap for defining your own keymap
        keymap = { preset = 'default' },

        appearance = {
          -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
          -- Adjusts spacing to ensure icons are aligned
          nerd_font_variant = 'mono'
        },

        -- (Default) Only show the documentation popup when manually triggered
        completion = { documentation = { auto_show = false } },

        -- Default list of enabled providers defined so that you can extend it
        -- elsewhere in your config, without redefining it, due to `opts_extend`
        sources = {
          default = { 'lsp', 'path', 'snippets', 'buffer' },
        },

        -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
        -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
        -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
        --
        -- See the fuzzy documentation for more information
        fuzzy = { implementation = "prefer_rust_with_warning" }
      },
      opts_extend = { "sources.default" }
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
-- keymap("n", "<Leader>tb", ":TagbarToggle<CR>", { desc = "Toggle Tagbar" })

-- -- 6. Telescope (MRU 및 RipGrep 대체: 훨씬 빠르고 강력한 검색)
-- local builtin = require('telescope.builtin')
-- keymap('n', '<Leader>m', builtin.oldfiles, { desc = "Telescope MRU" })
-- keymap('n', '<Leader>rg', builtin.live_grep, { desc = "Telescope Live Grep" })
-- keymap('n', '<Leader>ff', builtin.find_files, { desc = "Telescope Find Files" })

-- 7. Comment.nvim (Commentary 대체: Lua 기반의 더 똑똑한 주석 처리)
require('Comment').setup()
keymap("n", "<C-/>", "gcc", { remap = true })
keymap("v", "<C-/>", "gc", { remap = true })
keymap("n", "<C-_>", "gcc", { remap = true })
keymap("v", "<C-_>", "gc", { remap = true })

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

-- 10. Noice.nvim (Neovim UI 개선)
-- require("noice").setup({
--   lsp = {
--     -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
--     override = {
--       ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
--       ["vim.lsp.util.stylize_markdown"] = true,
--       ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
--     },
--   },
--   -- you can enable a preset for easier configuration
--   presets = {
--     bottom_search = true, -- use a classic bottom cmdline for search
--     command_palette = true, -- position the cmdline and popupmenu together
--     long_message_to_split = true, -- long messages will be sent to a split
--     inc_rename = false, -- enables an input dialog for inc-rename.nvim
--     lsp_doc_border = false, -- add a border to hover docs and signature help
--   },
-- })
