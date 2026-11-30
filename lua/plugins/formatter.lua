return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true })
			end,
			mode = { "n", "x" },
			desc = "Format buffer or selection",
		},
	},
	opts = {
		notify_on_error = false,
		default_format_opts = { lsp_format = "fallback" },
		format_on_save = function(buf)
			return {
				timeout_ms = 500,
				lsp_format = vim.bo[buf].filetype == "c" and "never" or "fallback",
			}
		end,
		formatters_by_ft = {
			lua = { "stylua" },
			markdown = { "prettier" },
		},
	},
}
