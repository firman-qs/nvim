return {
	{
		"folke/tokyonight.nvim",
		opts = {
			transparent = true,
			styles = {
				comments = { italic = false },
			},
		},
	},
	{
		"shaunsingh/nord.nvim",
	},
	-- {
	-- 	"Ferouk/bearded-nvim",
	-- 	opts = {
	-- 		flavor = "solarized-reversed", -- see flavor list below
	-- 		transparent = true,
	-- 		bold = true,
	-- 		italic = true,
	-- 		dim_inactive = false,
	-- 		terminal_colors = true,
	-- 	},
	-- },
	{
		"edeneast/nightfox.nvim",
		config = function()
			-- Default options
			require("nightfox").setup({
				options = {
					-- Compiled file's destination location
					compile_path = vim.fn.stdpath("cache") .. "/nightfox",
					compile_file_suffix = "_compiled", -- Compiled file suffix
					transparent = true, -- Disable setting background
					terminal_colors = true, -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
					dim_inactive = false, -- Non focused panes set to alternative background
					module_default = true, -- Default enable value for modules
					colorblind = {
						enable = false, -- Enable colorblind support
						simulate_only = false, -- Only show simulated colorblind colors and not diff shifted
						severity = {
							protan = 0, -- Severity [0,1] for protan (red)
							deutan = 0, -- Severity [0,1] for deutan (green)
							tritan = 0, -- Severity [0,1] for tritan (blue)
						},
					},
					styles = { -- Style to be applied to different syntax groups
						comments = "NONE", -- Value is any valid attr-list value `:help attr-list`
						conditionals = "NONE",
						constants = "NONE",
						functions = "NONE",
						keywords = "NONE",
						numbers = "NONE",
						operators = "NONE",
						strings = "NONE",
						types = "NONE",
						variables = "NONE",
					},
					inverse = { -- Inverse highlight for different types
						match_paren = false,
						visual = false,
						search = false,
					},
					modules = { -- List of various plugins and additional options
						-- ...
					},
				},
				palettes = {},
				specs = {},
				groups = {},
			})

			-- setup must be called before loading
			vim.cmd("colorscheme nightfox")
		end,
	},
	"shaunsingh/nord.nvim",
	{
		"miikanissi/modus-themes.nvim",
		opts = {
			transparent = true,
		},
	},
	"neanias/everforest-nvim",
	{
		"navarasu/onedark.nvim",
		opts = {
			style = "darker",
			transparent = false,
			term_colors = true,
			lualine = {
				transparent = true, -- lualine center bar transparency
			},
		},
	},
	{
		"mofiqul/dracula.nvim",
		opts = {
			colors = {
				bg = "#282A36",
				fg = "#F8F8F2",
				selection = "#44475A",
				comment = "#6272A4",
				red = "#FF5555",
				orange = "#FFB86C",
				yellow = "#F1FA8C",
				green = "#50fa7b",
				purple = "#BD93F9",
				cyan = "#8BE9FD",
				pink = "#FF79C6",
				bright_red = "#FF6E6E",
				bright_green = "#69FF94",
				bright_yellow = "#FFFFA5",
				bright_blue = "#D6ACFF",
				bright_magenta = "#FF92DF",
				bright_cyan = "#A4FFFF",
				bright_white = "#FFFFFF",
				menu = "#21222C",
				visual = "#3E4452",
				gutter_fg = "#4B5263",
				nontext = "#3B4048",
				white = "#ABB2BF",
				black = "#191A21",
			},
			show_end_of_buffer = true,
			transparent_bg = true,
			lualine_bg_color = "#44475a",
			italic_comment = true,
			overrides = {},
		},
	},
	{
		"craftzdog/solarized-osaka.nvim",
		opts = {
			style = "",
			transparent = true,
			styles = { comments = { italic = true }, keywords = { italic = true } },
		},
	},
	{
		"ellisonleao/gruvbox.nvim",
		opts = {
			bold = false,
			italic = { strings = false, emphasis = false, comments = false, operators = false, folds = false },
			transparent_mode = true,
		},
	},
}
