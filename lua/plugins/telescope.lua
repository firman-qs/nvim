return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope-ui-select.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			enabled = vim.fn.executable("make") == 1 and vim.fn.executable("cc") == 1,
			build = "make",
		},
	},
	config = function()
		local telescope = require("telescope")
		local actions = require("telescope.actions")
		local builtin = require("telescope.builtin")
		local themes = require("telescope.themes")

		telescope.setup({
			defaults = {
				path_display = { "truncate" },
				mappings = {
					i = {
						["<C-k>"] = actions.move_selection_previous,
						["<C-j>"] = actions.move_selection_next,
						["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
						["<Esc>"] = actions.close,
					},
				},
				borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
				layout_strategy = "flex",
				layout_config = {
					vertical = { width = 0.75, height = 0.9 },
					horizontal = { width = 0.85 },
					flex = { width = 0.85, height = 0.9 },
				},
			},
			extensions = { ["ui-select"] = { themes.get_dropdown() } },
		})
		pcall(telescope.load_extension, "fzf")
		telescope.load_extension("ui-select")

		local function map(keys, picker, desc)
			vim.keymap.set("n", keys, picker, { desc = desc })
		end
		local function search_buffer()
			builtin.current_buffer_fuzzy_find(themes.get_ivy({ winblend = 0, previewer = true }))
		end

		map("<leader>ph", builtin.help_tags, "Find help")
		map("<leader>pk", builtin.keymaps, "Find keymaps")
		map("<leader>pf", builtin.find_files, "Find files")
		map("<C-p>", builtin.find_files, "Find files")
		map("<leader>ps", builtin.builtin, "List Telescope pickers")
		map("<leader>pw", builtin.grep_string, "Search word under cursor")
		map("<leader>pg", builtin.live_grep, "Search project text")
		map("<leader>pd", builtin.diagnostics, "Find diagnostics")
		map("<leader>pr", builtin.resume, "Resume previous picker")
		map("<leader>p.", builtin.oldfiles, "Find recent files")
		map("<leader>bi", builtin.buffers, "Find buffers")
		map("<leader><leader>", builtin.buffers, "Find buffers")
		map("<leader>.", builtin.buffers, "Find buffers")
		map("<C-;>", builtin.buffers, "Find buffers")
		map("<leader>ht", builtin.colorscheme, "Pick a colorscheme")
		map("<leader>sb", search_buffer, "Search current buffer")
		map("<C-f>", search_buffer, "Search current buffer")
		map("<leader>/", function()
			builtin.current_buffer_fuzzy_find(themes.get_dropdown({ winblend = 10, previewer = false }))
		end, "Search current buffer")
		map("<leader>s/", function()
			builtin.live_grep({ grep_open_files = true, prompt_title = "Search Open Files" })
		end, "Search open files")
		map("<leader>sn", function()
			builtin.find_files({ cwd = vim.fn.stdpath("config"), follow = true })
		end, "Find Neovim config files")
	end,
}
