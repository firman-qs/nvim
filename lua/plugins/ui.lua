return {
	{
		"nvim-mini/mini.icons",
		main = "mini.icons",
		config = function()
			local icons = require("mini.icons")
			icons.setup()
			icons.mock_nvim_web_devicons()
		end,
	},
	{
		"folke/which-key.nvim",
		dependencies = { "nvim-mini/mini.icons" },
		event = "VeryLazy",
		opts = {
			delay = 0,
			icons = { mappings = vim.g.have_nerd_font },
			spec = {
				{ "<leader>p", group = "[S]earch", mode = { "n", "v" } },
				{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } },
				{ "gr", group = "LSP Actions", mode = { "n" } },
				{ "<leader>c", group = "[C]ode", mode = { "n", "x" } },
				{ "<leader>d", group = "[D]ocument" },
				{ "<leader>r", group = "[R]ename" },
				{ "<leader>s", group = "[S]earch" },
				{ "<leader>w", group = "[W]orkspace" },
				{ "<leader>t", group = "[T]oggle" },
			},
		},
	},
}
