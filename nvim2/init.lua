-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- bootstrap lazy.nvim, LazyVim and your plugins
-- VSCode detection
local is_vscode = vim.g.vscode ~= nil

require("config.options")
require("config.keymaps")

-- Skip heavy plugins and LSP when running in VSCode
if not is_vscode then
  require("config.lsp")
  -- require("config.plugins")
  require("config.autocmds")
else
  -- Minimal plugins for VSCode
  require("config.vscode")
end
