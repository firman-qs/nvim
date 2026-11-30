return {
	{ "lervag/vimtex", lazy = false },
	{
		"chomosuke/typst-preview.nvim",
		cmd = {
			"TypstPreview",
			"TypstPreviewStop",
			"TypstPreviewToggle",
			"TypstPreviewFollowCursor",
			"TypstPreviewNoFollowCursor",
			"TypstPreviewFollowCursorToggle",
			"TypstPreviewSyncCursor",
			"TypstPreviewUpdate",
		},
		opts = {
			get_root = function(path)
				local root = vim.env.TYPST_ROOT
				if root and root ~= "" then
					return root
				end
				local directory = vim.fs.dirname(vim.fn.fnamemodify(path, ":p"))
				return vim.fs.root(directory, { "typst.toml", ".git" }) or directory
			end,
		},
	},
}
