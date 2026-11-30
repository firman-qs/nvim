return {
	"2giosangmitom/sqmeow.nvim",
	main = "sqmeow",
	dependencies = { "MunifTanjim/nui.nvim" },
	cmd = "Sqmeow",
	keys = {
		{ "<leader>odd", "<cmd>Sqmeow toggle<CR>", desc = "Toggle database UI" },
		{ "<leader>odc", "<cmd>Sqmeow cancel<CR>", desc = "Cancel query" },
		{ "<leader>oda", "<cmd>Sqmeow add<CR>", desc = "Add database connection" },
		{ "<leader>ods", "<cmd>Sqmeow scratch<CR>", desc = "New database scratchpad" },
	},
	opts = {},
}
