return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-mini/mini.icons" },
	opts = function()
		local colors = {
			bg = "#000000",
			fg = "#c6c8d1",
			muted = "#6b7089",
			blue = "#84a0c6",
			green = "#b4be82",
			purple = "#a093c7",
			red = "#e27878",
			yellow = "#e2a478",
		}

		local theme = {
			normal = {
				a = { fg = colors.blue, bg = colors.bg },
				b = { fg = colors.fg, bg = colors.bg },
				c = { fg = colors.muted, bg = colors.bg },
			},
			insert = {
				a = { fg = colors.green, bg = colors.bg },
			},
			visual = {
				a = { fg = colors.purple, bg = colors.bg },
			},
			replace = {
				a = { fg = colors.red, bg = colors.bg },
			},
			command = {
				a = { fg = colors.yellow, bg = colors.bg },
			},
			inactive = {
				a = { fg = colors.muted, bg = colors.bg },
				b = { fg = colors.muted, bg = colors.bg },
				c = { fg = colors.muted, bg = colors.bg },
			},
		}

		return {
			options = {
				icons_enabled = true,
				theme = theme,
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
						color = { fg = colors.muted },
					},
				},

				lualine_c = {
					{
						"filename",
						path = 0,
						color = { fg = colors.fg },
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
						diagnostics_color = {
							error = { fg = colors.red },
							warn = { fg = colors.yellow },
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
						diff_color = {
							added = { fg = colors.green },
							modified = { fg = colors.blue },
							removed = { fg = colors.red },
						},
					},
					{
						"filetype",
						colored = false,
						icon_only = false,
						color = { fg = colors.muted },
					},
				},

				lualine_y = {
					{
						"progress",
						color = { fg = colors.muted },
					},
				},

				lualine_z = {
					{
						"location",
						color = { fg = colors.fg },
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
		}
	end,
}
