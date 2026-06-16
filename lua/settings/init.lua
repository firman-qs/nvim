print("Hello. Core settings and keymap loaded!")
vim.loader.enable()
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.o.pumheight = 9
-- Enable line numbers by default
vim.opt.number = true

-- vim.opt.showtabline = 2
-- Enable relative line numbers for easier navigation
vim.opt.relativenumber = true

-- vim.o.statuscolumn = "%s %l %r "

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- Enable mouse mode for easier resizing of splits, etc.
vim.opt.mouse = "a"

-- Don't show the mode, as it is already displayed in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim
-- Remove this option if you want your OS clipboard to remain independent
-- See `:help 'clipboard'`
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = false
-- vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
-- vim.opt.listchars = { tab = "· ", trail = "·", nbsp = "␣" }
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", eol = "󰌑" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Highlight the line where the cursor is located
vim.opt.cursorline = false

-- Minimal number of screen lines to keep above and below the cursor
vim.opt.scrolloff = 2

-- Highlight search results, but clear with <Esc> in normal mode
vim.opt.hlsearch = true

-- Enable smart indentation
vim.opt.smartindent = true

-- Enable line wrapping
vim.opt.wrap = false

-- conceal
-- vim.o.conceallevel = 2

-- Disable swapfile
vim.opt.swapfile = false

-- Disable backup file creation
vim.opt.backup = false

-- Set undo directory
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")

-- Append special characters to 'isfname'
vim.opt.isfname:append("@-@")

-- Set color column at 80 characters for better code readability
vim.opt.colorcolumn = "80"

-- Configure conceal behavior for LaTeX
-- vim.g.tex_conceal = "abdmg"

-- Set tabstop and shiftwidth for consistent indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

-- Disable search highlight with Escape
vim.keymap.set("n", "<Esc><Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<Esc>", "<cmd>noh<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode with <Esc><Esc>
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- latex shortocut becasuse my new keybaord backslas position is unreachable ssssssh
vim.keymap.set("i", "<C-i>", "\\", { desc = "add backslash" })
vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "ctrl backspace" })

-- Save file with Alt+S or <leader>fs
vim.keymap.set("n", "<leader>fs", vim.cmd.w, { desc = "Save File" })
vim.keymap.set("n", "<C-s>", vim.cmd.w, { desc = "Save File" })
vim.keymap.set("i", "<C-s>", vim.cmd.w, { desc = "Save File" })
-- vim.keymap.set("n", "<A-e>", ":Ex<cr>", { desc = "Open netrw" })
-- vim.keymap.set("n", "<leader>.", ":Ex<cr>", { desc = "Open netrw" })
-- vim.keymap.set("n", "<A-e>", ":Triptych<CR>", { desc = "Open triptych" })
-- vim.keymap.set("n", "<leader>.", ":Triptych<CR>", { desc = "Open triptych" })

-- Move lines up and down
vim.keymap.set("n", "<A-k>", ":m -2<CR>")
vim.keymap.set("n", "<A-j>", ":m +1<CR>")
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv")

-- Better movement
-- vim.keymap.set("n", "j", "gj")
-- vim.keymap.set("n", "k", "gk")

-- Improved line joining
vim.keymap.set("n", "J", "mzJ`z")

-- Scrolling improvements
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Better search navigation
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>wh", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<leader>wl", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<leader>wj", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<leader>wk", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Navigate quickfix list
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")

-- Replace word under cursor
-- vim.keymap.set(
-- 	"n",
-- 	"<leader>s",
-- 	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
-- 	{ desc = "Replace word under cursor" }
-- )
vim.keymap.set("x", "<C-c><C-h>", '"zy<Esc>:%s/<C-R>z//g<Left><Left>', { desc = "Replace word under cursor" })

-- Visual mode indentig
-- Stay in indent mod
vim.keymap.set("v", "<A-l>", ">gv")
vim.keymap.set("n", "<A-h>", "<<")
vim.keymap.set("v", "<A-h>", "<gv")
vim.keymap.set("n", "<A-l>", ">>")

-- Make current file executable
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Edit configuration file
vim.keymap.set("n", "<leader>fp", "<cmd>e ~/.config/nvim/init.lua<CR>")

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Toggler
vim.keymap.set("n", "<leader>tl", "<cmd>set number!<CR>", { desc = "[T]oggle [L]ine Numbers" })

-- Window management
vim.keymap.set("n", "<leader>wc", vim.cmd.close, { desc = "[W]indow [C]lose" })
vim.keymap.set("n", "<leader>wC", vim.cmd.close, { desc = "[W]indow [C]lose Except This" })
vim.keymap.set("n", "<leader>wv", vim.cmd.vsplit, { desc = "[W]indow Split [V]ertically" })
vim.keymap.set("n", "<leader>ws", vim.cmd.split, { desc = "[W]indow Split" })

-- Buffer management
vim.keymap.set("n", "<leader>bn", ":bn<cr>", { desc = "[B]uffer [N]ext" })
vim.keymap.set("n", "<leader>bp", ":bp<cr>", { desc = "[B]uffer [P]revious" })
-- vim.keymap.set("n", "<A-.>", ":bp<cr>", { desc = "[B]uffer [N]ext" })
-- vim.keymap.set("n", "<A-,>", ":bn<cr>", { desc = "[B]uffer [P]revious" })
vim.keymap.set("n", "<leader>bk", ":bd!<cr>", { desc = "[B]uffer [K]ill !!!" })
vim.keymap.set("n", "<A-c>", ":bd!<cr>", { desc = "[B]uffer [K]ill !!!" })

vim.keymap.set("c", "<space>", function()
	local mode = vim.fn.getcmdtype()
	if mode == "?" or mode == "/" then
		return ".*"
	else
		return " "
	end
end, { expr = true })
