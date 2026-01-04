return {
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		config = function()
			-- Default options:
			require("gruvbox").setup({
				undercurl = true,
				underline = true,
				bold = false,
				italic = {
					strings = false,
					emphasis = false,
					comments = false,
					operators = false,
					folds = false,
				},
				dim_inactive = false,
				transparent_mode = true,
			})
			-- vim.cmd("colorscheme gruvbox")
		end,
	},
	{

		"oonamo/ef-themes.nvim",
		config = function()
			require("ef-themes").setup({
				light = "ef-spring", -- Ef-theme to select for light backgrounds
				dark = "ef-bio", -- Ef-theme to select for dark backgrounds
				transparent = false,
				styles = {
					-- Set specific styles for specific highlight groups
					-- Can be any valid attr-list value. See `:h nvim_set_hl`
					comments = { italic = false },
					keywords = { bold = false },
					functions = {},
					variables = {},

					diagnostic = "default", -- Can be "full"
					pickers = "default", -- Can be "borderless"
				},

				modules = {
					-- Enable/Disable highlights for a module
					-- See `h: EfThemes-modules` for the list of available modules
					blink = true,
					fzf = false,
					mini = true,
					semantic_tokens = false,
					snacks = false,
					treesitter = true,
				},

				--- Override any color from the ef-theme
				---@param colors Ef-Theme
				---@param name string
				on_colors = function(colors, name) end,

				--- Override specific highlights
				---@param highlights table
				---@param colors Ef-Theme
				---@param name string
				---@return table
				on_highlights = function(highlights, colors, name)
					-- Returns a table of highlights
					-- return {
					--   Normal = { fg = colors.fg_alt, bg = colors.bg_inactive }
					--   ObscurePlugin = { fg = colors.yellow_faint }
					-- }
				end,

				options = {
					compile = true, -- Whether to compile a theme
					compile_path = vim.fn.stdpath("cache") .. "/ef-themes", -- Directory in which to place compiled themes
				},
			})

			vim.cmd.colorscheme("ef-theme") -- or specify a theme like ef-elea-dark
		end,
	},
}
