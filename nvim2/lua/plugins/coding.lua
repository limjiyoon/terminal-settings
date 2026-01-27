return {
  -- Mason (extend LazyVim's config)
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  -- Autopairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- Blink.cmp
  {
    "saghen/blink.cmp",
    dependencies = { "rafamadriz/friendly-snippets" },
    version = "1.*",
    opts = {
      keymap = {
        preset = "default",
        ["<Tab>"] = { "select_and_accept", "fallback" },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = { documentation = { auto_show = false } },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    opts_extend = { "sources.default" },
  },

  -- Comment.nvim
  {
    "numToStr/Comment.nvim",
    opts = {},
    keys = {
      { "<C-/>", "gcc", mode = "n", remap = true, desc = "Comment line" },
      { "<C-/>", "gc", mode = "v", remap = true, desc = "Comment selection" },
      { "<C-_>", "gcc", mode = "n", remap = true, desc = "Comment line" },
      { "<C-_>", "gc", mode = "v", remap = true, desc = "Comment selection" },
    },
  },

  -- Rainbow CSV
  { "mechatroner/rainbow_csv" },

  -- Python PEP8 indent
  { "hynek/vim-python-pep8-indent" },

  -- Github dashboard
  {
    "junegunn/vim-github-dashboard",
    init = function()
      vim.g.github_dashboard = {
        username = "limjiyoon",
        password = "secret",
        position = "bottom",
        emoji = 0,
        open_command = "open",
      }
    end,
  },
}
