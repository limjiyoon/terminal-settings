return {
  -- Add onedark colorscheme
  {
    "navarasu/onedark.nvim",
    priority = 1000,
    opts = {
      colors = {
        black = "#2F343F",
        purple = "#c594c5",
      },
    },
  },

  -- Tell LazyVim to use onedark
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "onedark",
    },
  },
}
