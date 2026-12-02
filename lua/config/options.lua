-- General editor settings.
local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus" -- share system clipboard
opt.breakindent = true
opt.undofile = true
opt.ignorecase = true
opt.smartcase = true
opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 300
opt.splitright = true
opt.splitbelow = true
opt.inccommand = "split"
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.termguicolors = true
opt.showmode = false -- mode lives in the statusline
opt.laststatus = 3 -- single statusline across splits
opt.showtabline = 2 -- always show editor tabs
opt.cmdheight = 1
opt.pumheight = 12
opt.fillchars = {
	vert = "│",
	horiz = "─",
	eob = " ",
	fold = " ",
	diff = "╱",
}
if vim.fn.has("nvim-0.11") == 1 then
	opt.winborder = "rounded"
end

-- Indentation (2 spaces by default; Go uses tabs, handled per-filetype below).
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

-- Show whitespace nicely.
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Go convention: real tabs.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.bo.expandtab = false
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})

-- Highlight yanked text.
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank()
  end,
})
