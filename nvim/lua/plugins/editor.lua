return {
  -- Easy align
  {
    "junegunn/vim-easy-align",
    keys = {
      { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" }, desc = "Easy Align" },
    },
  },

  -- Surround
  { "tpope/vim-surround" },
  { "tpope/vim-repeat" },

  -- Multiple cursors
  { "terryma/vim-multiple-cursors" },

  -- Fast fold
  { "Konfekt/FastFold" },

  -- Outline (tagbar alternative)
  {
    "hedyhli/outline.nvim",
    lazy = true,
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>tb", "<cmd>Outline<CR>", desc = "Toggle outline" },
    },
    opts = {},
  },

  -- Nvim-tree
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      view = { width = 30 },
      renderer = {
        group_empty = true,
        icons = { show = { file = true, folder = true } },
      },
    },
    keys = {
      { "<Leader>nt", "<cmd>NvimTreeToggle<CR>", desc = "Toggle Nvim-Tree" },
    },
  },

  -- Gitsigns (extend LazyVim's config)
  {
    "lewis6991/gitsigns.nvim",
    opts = {},
    keys = {
      {
        "<leader>gf",
        function()
          require("gitsigns").blame_line()
        end,
        desc = "Git Blame line",
      },
    },
  },

  -- Length matters
  {
    "whatyouhide/vim-lengthmatters",
    init = function()
      vim.g.lengthmatters_on_by_default = 0
    end,
    keys = {
      { "<Leader>lm", "<cmd>LengthmattersToggle<CR>", desc = "Toggle LengthMatters" },
    },
  },

  -- mermaid diagram live preview
  {
    "selimacerbas/markdown-preview.nvim",
    dependencies = { "selimacerbas/live-server.nvim" },
    config = function()
      require("markdown_preview").setup({
        -- all optional; sane defaults shown
        instance_mode = "takeover", -- "takeover" (one tab) or "multi" (tab per instance)
        port = 0, -- 0 = auto (8421 for takeover, OS-assigned for multi)
        open_browser = true,
        debounce_ms = 300,
        mermaid_renderer = "rust",
      })
    end,
    keys = {
      { "<Leader>mps", "<cmd>MarkdownPreview<cr>", desc = "Markdown: Start preview" },
    },
  },
}
