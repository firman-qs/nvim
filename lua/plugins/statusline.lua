local function statusline_theme()
	local theme = vim.deepcopy(require("lualine.utils.loader").load_theme("auto"))
	local statusline = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false })
	local background = statusline.bg and ("#%06x"):format(statusline.bg) or theme.normal.c.bg
	if not background or background:upper() == "NONE" then
		background = vim.o.background == "dark" and "#171A20" or "#F1F3F5"
	end
	local muted = vim.tbl_get(theme, "normal", "b", "fg") or theme.normal.c.fg

	for mode, sections in pairs(theme) do
		for section, colors in pairs(sections) do
			-- Keep the mode accent readable after removing its colored background.
			if
				section == "a"
				and mode ~= "inactive"
				and colors.bg
				and colors.bg:lower() ~= background:lower()
				and colors.bg:upper() ~= "NONE"
			then
				colors.fg = colors.bg
			elseif section ~= "a" then
				colors.fg = muted
			end
			colors.bg = background
		end
	end
	return theme
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-mini/mini.icons" },
	opts = {
		options = {
			icons_enabled = false,
			theme = statusline_theme,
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
						return str:sub(1, 2)
					end,
					padding = { left = 1, right = 1 },
				},
			},
			lualine_b = { "branch" },
			lualine_c = {
				{
					"filename",
					path = 0,
					symbols = {
						modified = " [Modified]",
						readonly = " [Read-only]",
						unnamed = "[Untitled]",
						newfile = " [New]",
					},
				},
				{
					"diagnostics",
					colored = false,
					sources = { "nvim_diagnostic" },
					sections = { "error", "warn" },
					symbols = {
						error = "E:",
						warn = "W:",
					},
				},
			},

			lualine_x = {
				{
					"diff",
					colored = false,
					symbols = {
						added = "+",
						modified = "~",
						removed = "-",
					},
				},
				"filetype",
				"progress",
				{
					"location",
					padding = { left = 1, right = 2 },
				},
			},
			lualine_y = {},
			lualine_z = {},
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
