-- Disable LazyVim plugins you don't want
return {
  { "folke/which-key.nvim", enabled = false },
  -- Disable smooth scrolling (snacks.nvim scroll)
  {
    "folke/snacks.nvim",
    opts = {
      scroll = { enabled = false },
    },
  },

  -- If using mini.animate, disable it too
  { "nvim-mini/mini.nvim", enabled = false },
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  { "folke/which-key.nvim", enabled = false },
}
