return {
  -- Lualine (override LazyVim's default)
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        theme = "onedark",
        section_separators = "",
        component_separators = "|",
        disabled_filetypes = { "NvimTree", "packer" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { "filename" },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      tabline = {
        lualine_a = { { "buffers", show_filename_only = true, hide_filename_extension = false } },
      },
    },
  },

  -- Indent blankline
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },

  -- Startify
  { "mhinz/vim-startify" },

  -- Colorizer
  { "norcalli/nvim-colorizer.lua" },

  -- Render markdown
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
}
