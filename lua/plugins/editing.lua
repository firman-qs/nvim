return {
	{ "NMAC427/guess-indent.nvim", opts = {} },
	{
		"folke/todo-comments.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false },
	},
	{
		"nvim-mini/mini.ai",
		main = "mini.ai",
		opts = {
			-- Leave Neovim's Treesitter incremental selection mappings free.
			mappings = { around_next = "aa", inside_next = "ii" },
			n_lines = 500,
		},
	},
	{ "kylechui/nvim-surround", opts = {} },
	{ "christoomey/vim-tmux-navigator" },
	{
		"brenoprata10/nvim-highlight-colors",
		keys = {
			{
				"<leader>tc",
				function()
					require("nvim-highlight-colors").toggle()
				end,
				desc = "Toggle color highlighting",
			},
		},
		config = function()
			local colors = require("nvim-highlight-colors")
			colors.setup()
			colors.turn_off()
		end,
	},
}
