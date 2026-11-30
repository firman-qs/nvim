return {
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		opts = {
			signs = {
				left = "",
				right = "",
				diag = "",
				arrow = "    ",
				up_arrow = "    ",
				vertical = " │",
				vertical_end = " └",
			},
			blend = { factor = 0.1 },
		},
	},
	{
		"hedyhli/outline.nvim",
		cmd = "Outline",
		keys = { { "<A-q>", "<cmd>Outline<CR>", desc = "Toggle outline" } },
		opts = { outline_window = { position = "left", width = 27 } },
	},
	{
		"VidocqH/lsp-lens.nvim",
		opts = {},
		keys = { { "<leader>ll", "<cmd>LspLensToggle<CR>", desc = "Toggle LSP lens" } },
		lazy = false,
	},
}
