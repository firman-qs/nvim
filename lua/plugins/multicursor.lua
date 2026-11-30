return {
	"jake-stewart/multicursor.nvim",
	config = function()
		local mc = require("multicursor-nvim")

		mc.setup()
		local set = vim.keymap.set

		set({ "n", "v" }, "<A-d>", function()
			mc.matchAddCursor(1)
		end, { desc = "Add next matching cursor" })
		set({ "n", "v" }, "<A-D>", function()
			mc.matchSkipCursor(1)
		end, { desc = "Skip next match" })

		set({ "n", "v" }, "<leader>mca", mc.matchAllAddCursors, { desc = "MC: Add all matching" })

		set({ "n", "v" }, "<A-n>", mc.nextCursor, { desc = "MC: go to next multi cursor" })
		set({ "n", "v" }, "<A-p>", mc.prevCursor, { desc = "MC: go to prev multi cursor" })

		set({ "n", "v" }, "<leader>mcx", mc.deleteCursor, { desc = "MC: delete this cursor" })

		set("n", "<c-leftmouse>", mc.handleMouse, { desc = "MC: mouse selection" })

		set("n", "<esc>", function()
			if not mc.cursorsEnabled() then
				mc.enableCursors()
			elseif mc.hasCursors() then
				mc.clearCursors()
			else
				vim.cmd.nohlsearch()
			end
		end)

		set("n", "<leader>mcr", mc.restoreCursors, { desc = "MC: Restore cursors" })

		set("n", "<leader>mcA", mc.alignCursors, { desc = "MC: align all cursors" })

		local hl = vim.api.nvim_set_hl
		hl(0, "MultiCursorCursor", { link = "Cursor" })
		hl(0, "MultiCursorVisual", { link = "Visual" })
		hl(0, "MultiCursorSign", { link = "SignColumn" })
		hl(0, "MultiCursorDisabledCursor", { link = "Visual" })
		hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
		hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
	end,
}
