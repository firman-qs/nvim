return {
	"akinsho/bufferline.nvim",
	dependencies = { "nvim-mini/mini.icons" },
	opts = function()
		local bufferline = require("bufferline")
		return {
			highlights = function(defaults)
				local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
				local background = normal.bg and ("#%06x"):format(normal.bg) or "NONE"
				-- Neovim draws this group underneath Bufferline's own highlights.
				vim.api.nvim_set_hl(0, "TabLineFill", { link = "Normal" })

				for _, highlight in pairs(defaults.highlights) do
					highlight.bg = background
					highlight.ctermbg = normal.ctermbg
				end
				return defaults.highlights
			end,
			options = {
				mode = "tabs",
				style_preset = {
					bufferline.style_preset.no_italic,
					bufferline.style_preset.no_bold,
				},
				themable = false,
				numbers = "ordinal",
				middle_mouse_command = "bdelete! %d",
				indicator = {
					style = "none",
				},
				buffer_close_icon = "󰅖",
				modified_icon = "+ ",
				close_icon = " ",
				left_trunc_marker = "< ",
				right_trunc_marker = "> ",
				max_name_length = 30,
				max_prefix_length = 15,
				truncate_names = true,
				tab_size = 10,
				show_buffer_icons = false,
				show_buffer_close_icons = false,
				show_close_icon = false,
				show_tab_indicators = false,
				show_duplicate_prefix = false,
				duplicates_across_groups = true,
				persist_buffer_sort = true,
				move_wraps_at_ends = false,
				separator_style = { "", "" },
				always_show_bufferline = true,
				hover = {
					enabled = false,
					delay = 200,
					reveal = { "close" },
				},
				pick = {
					alphabet = "abcdefghijklmopqrstuvwxyzABCDEFGHIJKLMOPQRSTUVWXYZ1234567890",
				},
			},
		}
	end,
}
