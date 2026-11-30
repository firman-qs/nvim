return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-mini/mini.icons" },
	opts = {
		options = {
			icons_enabled = true,
			theme = "auto",
			globalstatus = true,

			component_separators = { left = "", right = "" },
			section_separators = { left = "", right = "" },

			always_divide_middle = true,
			always_show_tabline = false,

			disabled_filetypes = {
				statusline = {
					"alpha",
					"dashboard",
					"starter",
				},
			},
		},

		sections = {
			lualine_a = {
				{
					"mode",
					fmt = function(str)
						return str:sub(1, 1)
					end,
					icon = "▊",
					padding = { left = 0, right = 1 },
				},
			},

			lualine_b = {
				{
					"branch",
					icon = "",
				},
			},

			lualine_c = {
				{
					"filename",
					path = 0,
					symbols = {
						modified = " ●",
						readonly = " ",
						unnamed = "[Untitled]",
						newfile = " +",
					},
				},
				{
					"diagnostics",
					sources = { "nvim_diagnostic" },
					sections = { "error", "warn" },
					symbols = {
						error = " ",
						warn = " ",
					},
				},
			},

			lualine_x = {
				{
					"diff",
					symbols = {
						added = "+",
						modified = "~",
						removed = "-",
					},
				},
				{
					"filetype",
					colored = false,
					icon_only = false,
				},
			},

			lualine_y = {
				{
					"progress",
				},
			},

			lualine_z = {
				{
					"location",
					padding = { left = 1, right = 2 },
				},
			},
		},

		inactive_sections = {
			lualine_a = {},
			lualine_b = {},
			lualine_c = { "filename" },
			lualine_x = { "location" },
			lualine_y = {},
			lualine_z = {},
		},

		tabline = {},
		winbar = {},
		inactive_winbar = {},
		extensions = {},
	},
}
