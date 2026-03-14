-- Disable LazyVim plugins you don't want
return {
  -- Disable smooth scrolling (snacks.nvim scroll)
  {
    "folke/snacks.nvim",
    opts = {
      scroll = { enabled = false },
    },
  },

  -- If using mini.animate, disable it too
  { "nvim-mini/mini.nvim", enabled = false },
}
