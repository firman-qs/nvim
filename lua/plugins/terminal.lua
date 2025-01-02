return {
	{
		"numToStr/FTerm.nvim",
		config = function()
			require("FTerm").setup({
				border = "solid",
				dimensions = {
					height = 0.9,
					width = 0.8,
				},
			})
			-- Example keybindings
			vim.keymap.set("n", "<A-o>", '<CMD>lua require("FTerm").toggle()<CR>')
			vim.keymap.set("t", "<A-o>", '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>')
		end,
	},
}
