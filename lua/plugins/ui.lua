return {
	{
		"b0o/incline.nvim",
		event = "VeryLazy",
		config = function()
			require("incline").setup({
				---@class InclineRenderProps
				---@field buf number
				---@field win number
				---@field focused boolean

				---@param props InclineRenderProps
				render = function(props)
					if not props.focused then
						return ""
					end

					local count = vim.fn.searchcount({ recompute = 1, maxcount = -1 })
					local contents = vim.fn.getreg("/")
					if string.len(contents) == 0 then
						return ""
					end

					return {
						{
							" ? ",
							group = "dkoStatusKey",
						},
						{
							(" %s "):format(contents),
							group = "IncSearch",
						},
						{
							(" %d/%d "):format(count.current, count.total),
							group = "dkoStatusValue",
						},
					}
				end,

				window = {
					placement = {
						horizontal = "right",
						vertical = "top",
					},
					margin = { horizontal = 0 },
					padding = 0,
				},
			})
		end,
	},
	{
		"amrbashir/nvim-docs-view",
		lazy = true,
		cmd = "DocsViewToggle",
		opts = {
			position = "bottom",
			width = 60,
		},
	},
	-- {
	-- 	"Bekaboo/dropbar.nvim",
	-- 	-- optional, but required for fuzzy finder support
	-- 	dependencies = {
	-- 		"nvim-telescope/telescope-fzf-native.nvim",
	-- 		build = "make",
	-- 	},
	-- 	config = function()
	-- 		local dropbar_api = require("dropbar.api")
	-- 		vim.keymap.set("n", "<A-b>", dropbar_api.pick, { desc = "Pick symbols in winbar" })
	-- 		vim.keymap.set("n", "[;", dropbar_api.goto_context_start, { desc = "Go to start of current context" })
	-- 		vim.keymap.set("n", "];", dropbar_api.select_next_context, { desc = "Select next context" })
	-- 	end,
	-- },
}
