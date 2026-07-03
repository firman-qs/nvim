local u = require("utils")
do
	-- =====================================================================
	-- tokyo night
	-- ---------------------------------------------------------------------
	vim.pack.add({ u.gh("folke/tokyonight.nvim") })
	---@diagnostic disable-next-line: missing-fields
	require("tokyonight").setup({
		styles = {
			comments = { italic = false }, -- Disable italics in comments
			transparent = true,
			terminal_colors = true,
		},
	})
	-- vim.cmd.colorscheme("tokyonight-night")

	-- =====================================================================
	-- gruvbox
	-- ---------------------------------------------------------------------
	vim.pack.add({ u.gh("ellisonleao/gruvbox.nvim") })
	require("gruvbox").setup({
		undercurl = true,
		underline = true,
		bold = false,
		italic = {
			strings = false,
			emphasis = false,
			comments = false,
			operators = false,
			folds = false,
		},
		dim_inactive = false,
		transparent_mode = true,
	})
	-- vim.cmd.colorscheme("gruvbox")

	-- =====================================================================
	-- one dark
	-- ---------------------------------------------------------------------
	vim.pack.add({
		"https://github.com/navarasu/onedark.nvim",
	})
	require("onedark").setup({
		style = "darker",
	})
	require("onedark").load()
end
