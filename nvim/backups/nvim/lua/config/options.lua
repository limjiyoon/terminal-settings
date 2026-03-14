-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- ==========================================================================
-- 1. 전역 변수 및 Leader 설정
-- ==========================================================================
vim.g.mapleader = ","

local opt = vim.opt

opt.encoding = "utf-8"
opt.number = true -- set nu
opt.relativenumber = false
opt.backspace = { "indent", "eol", "start" }
opt.startofline = false
opt.autoread = true

-- 검색 및 매칭
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.wildmenu = true
opt.wildmode = { "list:longest", "full" }

-- UI 및 디스플레이
opt.ruler = true
opt.background = "dark"
opt.splitright = true
opt.splitbelow = true
opt.mouse = "a"
opt.hidden = true
opt.history = 1000
opt.scrolloff = 1

-- 들여쓰기 (Tabs & Indent)
opt.autoindent = true
opt.expandtab = true
opt.smarttab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4

-- 성능 및 최적화
opt.cursorcolumn = false
opt.cursorline = false
opt.ttimeoutlen = 50
opt.synmaxcol = 400
opt.clipboard = "unnamedplus"

-- 백업 및 언두 (Persistent Undo)
opt.backup = false
opt.swapfile = false
opt.writebackup = false -- set nowb
opt.undofile = true
local backup_dir = vim.fn.expand("~/.config/nvim/backups")
if vim.fn.isdirectory(backup_dir) == 0 then
  vim.fn.mkdir(backup_dir, "p")
end
opt.undodir = backup_dir

-- 폴딩 (Folding)
opt.foldenable = false
opt.foldmethod = "marker"
opt.foldlevel = 0
opt.foldnestmax = 10
