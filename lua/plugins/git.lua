local utils = require("utils")
do
	-- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
	--
	-- See `:help gitsigns` to understand what each configuration key does.
	-- Adds git related signs to the gutter, as well as utilities for managing changes
	vim.pack.add({ utils.gh("lewis6991/gitsigns.nvim") })
	require("gitsigns").setup({
		signs = {
			add = { text = "+" },
			change = { text = ">" },
			delete = { text = "d" },
			topdelete = { text = "d" },
			changedelete = { text = "~" },
			untracked = { text = "u" },
		},
		signs_staged = {
			add = { text = "+" },
			change = { text = ">" },
			delete = { text = "d" },
			topdelete = { text = "d" },
			changedelete = { text = "~" },
			untracked = { text = "u" },
		},
		signs_staged_enable = true,
		signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
		numhl = false, -- Toggle with `:Gitsigns toggle_numhl`
		linehl = false, -- Toggle with `:Gitsigns toggle_linehl`
		word_diff = false, -- Toggle with `:Gitsigns toggle_word_diff`
		watch_gitdir = {
			follow_files = true,
		},
		auto_attach = true,
		attach_to_untracked = false,
		current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
		current_line_blame_opts = {
			virt_text = true,
			virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
			delay = 1000,
			ignore_whitespace = false,
			virt_text_priority = 100,
			use_focus = true,
		},
		current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
		sign_priority = 6,
		update_debounce = 100,
		status_formatter = nil, -- Use default
		max_file_length = 40000, -- Disable if file is longer than this (in lines)
		preview_config = {
			-- Options passed to nvim_open_win
			border = "single",
			style = "minimal",
			relative = "cursor",
			row = 0,
			col = 1,
		},
	})
	vim.keymap.set("n", "<leader>gw", "<cmd>Gitsigns toggle_word_diff<CR>", { desc = "Gitsigns toggle_word_diff" })
	vim.keymap.set("n", "<leader>gd", "<cmd>Gitsigns toggle_deleted<CR>", { desc = "Gitsigns toggle_deleted" })
	vim.keymap.set(
		"n",
		"<leader>gh",
		"<cmd>Gitsigns preview_hunk_inline<CR>",
		{ desc = "Gitsigns preview_hunk_inline" }
	)
end
