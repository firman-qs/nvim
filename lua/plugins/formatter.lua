local utils = require("utils")
do
	vim.pack.add({ utils.gh("stevearc/conform.nvim") })
	require("conform").setup({
		notify_on_error = false,

		-- OPTION A -- specify which to enable
		-- format_on_save = function(bufnr)
		-- 	-- You can specify filetypes to autoformat on save here:
		-- 	local enabled_filetypes = {
		-- 		lua = true,
		-- 		-- python = true,
		-- 	}
		-- 	if enabled_filetypes[vim.bo[bufnr].filetype] then
		-- 		return { timeout_ms = 500 }
		-- 	else
		-- 		return nil
		-- 	end
		-- end,
		--
		-- OPTION B -- specificify which to disable
		format_on_save = function(bufnr)
			-- Disable "format_on_save lsp_fallback" for languages that don't
			-- have a well standardized coding style. You can add additional
			-- languages here or re-enable it for the disabled ones.
			--
			-- never writes C, so i put it just for example
			local disable_filetypes = { c = true }
			local lsp_format_opt
			if disable_filetypes[vim.bo[bufnr].filetype] then
				lsp_format_opt = "never"
			else
				lsp_format_opt = "fallback"
			end
			return {
				timeout_ms = 500,
				lsp_format = lsp_format_opt,
			}
		end,
		default_format_opts = {
			lsp_format = "fallback", -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
		},
		-- You can also specify external formatters in here.
		formatters_by_ft = {
			-- rust = { 'rustfmt' },
			-- Conform can also run multiple formatters sequentially
			-- python = { "isort", "black" },
			--
			-- You can use 'stop_after_first' to run the first available formatter from the list
			-- javascript = { "prettierd", "prettier", stop_after_first = true },
		},
	})

	vim.keymap.set({ "n", "v" }, "<leader>f", function()
		require("conform").format({ async = true })
	end, { desc = "[F]ormat buffer" })
end
