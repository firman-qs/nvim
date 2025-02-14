return {
	{
		"lervag/vimtex",
		ft = "tex",
		event = "BufEnter",
		lazy = true,
		-- tag = "v2.15", -- uncomment to pin to a specific release
		-- to enable shell escape add:
		-- %! TEX program = pdf_escaped
		-- at the very top of the document
		init = function()
			vim.g.vimtex_quickfix_open_on_warning = 0
			vim.g.vimtex_view_method = "zathura"
			vim.g.vimtex_quickfix_ignore_filters = {
				"Underfull \\hbox",
				"Overfull \\hbox",
				"LaTeX Warning: .+ float specifier changed to",
				"LaTeX hooks Warning",
				'Package siunitx Warning: Detected the "physics" package:',
				"Package hyperref Warning: Token not allowed in a PDF string",
				"Unknown language 'latin'",
			}
		end,
	},
}
