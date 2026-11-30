vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.mouse = "a"
opt.showmode = false
opt.pumheight = 9
opt.confirm = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.inccommand = "split"

opt.splitright = true
opt.splitbelow = true
opt.scrolloff = 2
opt.cursorline = false
opt.updatetime = 250
opt.timeoutlen = 300

opt.wrap = false
opt.breakindent = true
opt.smartindent = true
opt.textwidth = 80
opt.colorcolumn = "80"
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.list = false
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", eol = "󰌑" }
opt.isfname:append("@-@")

opt.undofile = true
opt.undodir = vim.fn.expand("~/.vim/undodir")
opt.swapfile = false
opt.backup = false

vim.schedule(function()
	opt.clipboard = "unnamedplus"
end)
