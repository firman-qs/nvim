return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
			"saghen/blink.cmp",
			{ "j-hui/fidget.nvim", opts = {} },
		},
		config = function()
			local servers = require("config.servers")
			local names = vim.tbl_keys(servers)
			table.sort(names)

			vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
			for name, settings in pairs(servers) do
				vim.lsp.config(name, settings)
			end

			require("mason-lspconfig").setup({
				ensure_installed = names,
				automatic_enable = names,
			})
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = { ensure_installed = { "stylua", "prettier" } },
	},
	{
		"pmizio/typescript-tools.nvim",
		ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
		dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig", "saghen/blink.cmp" },
		opts = function()
			return { capabilities = require("blink.cmp").get_lsp_capabilities() }
		end,
	},
}
