return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	config = function()
		local mc = require("multicursor-nvim")

		mc.setup()
		local set = vim.keymap.set

		-- Add or skip adding a new cursor by matching word/selection
		set({ "n", "v" }, "<A-d>", function()
			mc.matchAddCursor(1)
		end, { desc = "Multi cursors add next maching" })
		set({ "n", "v" }, "<A-D>", function()
			mc.matchSkipCursor(1)
		end, { desc = "Multi cursors skip next maching" })

		-- Add all matches in the document
		set({ "n", "v" }, "<leader>mca", mc.matchAllAddCursors, { desc = "MC: Add all matching" })

		-- Rotate the main cursor.
		set({ "n", "v" }, "<A-n>", mc.nextCursor, { desc = "MC: go to next multi cursor" })
		set({ "n", "v" }, "<A-p>", mc.prevCursor, { desc = "MC: go to prev multi cursor" })

		-- Delete the main cursor.
		set({ "n", "v" }, "<leader>mcx", mc.deleteCursor, { desc = "MC: delete this cursor" })

		-- Add and remove cursors with control + left click.
		set("n", "<c-leftmouse>", mc.handleMouse, { desc = "MC: mouse selection" })

		set("n", "<esc>", function()
			if not mc.cursorsEnabled() then
				mc.enableCursors()
			elseif mc.hasCursors() then
				mc.clearCursors()
			else
				-- Default <esc> handler.
			end
		end)

		-- bring back cursors if you accidentally clear them
		set("n", "<leader>mcr", mc.restoreCursors, { desc = "MC: restor previous cursors history" })

		-- Align cursor columns.
		set("n", "<leader>mcA", mc.alignCursors, { desc = "MC: align all cursors" })

		-- Customize how cursors look.
		local hl = vim.api.nvim_set_hl
		hl(0, "MultiCursorCursor", { link = "Cursor" })
		hl(0, "MultiCursorVisual", { link = "Visual" })
		hl(0, "MultiCursorSign", { link = "SignColumn" })
		hl(0, "MultiCursorDisabledCursor", { link = "Visual" })
		hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
		hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
	end,
}
