local utils = require("utils")
do
	-- =====================================================================
	-- nice icons
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("nvim-tree/nvim-web-devicons") })

	-- =====================================================================
	-- indentation
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("NMAC427/guess-indent.nvim") })
	require("guess-indent").setup({})

	-- =====================================================================
	-- Todo Comments
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("folke/todo-comments.nvim") })
	require("todo-comments").setup({ signs = false })

	-- =====================================================================
	-- Tab/bufferline
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("akinsho/bufferline.nvim") })
	local bufferline = require("bufferline")
	bufferline.setup({
		options = {
			mode = "tabs", -- set to "tabs" to only show tabpages instead
			style_preset = {
				bufferline.style_preset.no_italic,
				bufferline.style_preset.no_bold,
			},
			themable = true, -- allows highlight groups to be overriden i.e. sets highlights as default
			numbers = "ordinal", -- | "buffer_id" | "both" | function({ ordinal, id, lower, raise }): string,
			middle_mouse_command = "bdelete! %d", -- can be a string | function, | false see "Mouse actions"
			indicator = {
				-- icon = '▎', -- this should be omitted if indicator style is not 'icon'
				style = "none", -- 'icon' | 'underline' | 'none',
			},
			buffer_close_icon = "󰅖",
			modified_icon = "+ ",
			close_icon = " ",
			left_trunc_marker = "< ",
			right_trunc_marker = "> ",
			--- name_formatter can be used to change the buffer's label in the bufferline.
			--- Please note some names can/will break the
			--- bufferline so use this at your discretion knowing that it has
			--- some limitations that will *NOT* be fixed.
			-- name_formatter = function(buf) -- buf contains:
			-- 	-- name                | str        | the basename of the active file
			-- 	-- path                | str        | the full path of the active file
			-- 	-- bufnr               | int        | the number of the active buffer
			-- 	-- buffers (tabs only) | table(int) | the numbers of the buffers in the tab
			-- 	-- tabnr (tabs only)   | int        | the "handle" of the tab, can be converted to its ordinal number using: `vim.api.nvim_tabpage_get_number(buf.tabnr)`
			-- end,
			max_name_length = 30,
			max_prefix_length = 15, -- prefix used when a buffer is de-duplicated
			truncate_names = true, -- whether or not tab names should be truncated
			tab_size = 10,
			show_buffer_icons = false, -- disable filetype icons for buffers
			show_buffer_close_icons = false,
			show_close_icon = false,
			show_tab_indicators = false,
			show_duplicate_prefix = false, -- whether to show duplicate buffer prefix
			duplicates_across_groups = true, -- whether to consider duplicate paths in different groups as duplicates
			persist_buffer_sort = true, -- whether or not custom sorted buffers should persist
			move_wraps_at_ends = false, -- whether or not the move command "wraps" at the first or last position
			-- can also be a table containing 2 custom separators
			-- [focused and unfocused]. eg: { '|', '|' }
			-- separator_style = "slant" | "slope" | "thick" | "thin" | { "any", "any" },
			separator_style = { "", "" },
			-- enforce_regular_tabs = false | true,
			always_show_bufferline = true,
			-- auto_toggle_bufferline = true | false,
			hover = {
				enabled = false,
				delay = 200,
				reveal = { "close" },
			},
			pick = {
				alphabet = "abcdefghijklmopqrstuvwxyzABCDEFGHIJKLMOPQRSTUVWXYZ1234567890",
			},
		},
	})

	vim.keymap.set("n", "<C-t>", "<Cmd>tabnew<CR>", { desc = "New Tab" })
	vim.keymap.set("n", "<C-w>", "<Cmd>tabclose<CR>", { desc = "Kill Current Tab" })
	vim.keymap.set("n", "<A-,>", "<Cmd>tabprevious<CR>", { desc = "Next Tab" })
	vim.keymap.set("n", "<A-.>", "<Cmd>tabnext<CR>", { desc = "Previous Tab" })
	vim.keymap.set("n", "H", "<Cmd>tabmove -1<CR>", { desc = "Swap with Next Tab" })
	vim.keymap.set("n", "L", "<Cmd>tabmove +1<CR>", { desc = "Swap with Previous Tab" })
	vim.keymap.set("n", "<A-1>", "1gt", { desc = "Go to 1st tab" })
	vim.keymap.set("n", "<A-2>", "2gt", { desc = "Go to 2nd tab" })
	vim.keymap.set("n", "<A-3>", "3gt", { desc = "Go to 3rd tab" })
	vim.keymap.set("n", "<A-4>", "4gt", { desc = "Go to 4th tab" })
	vim.keymap.set("n", "<A-5>", "5gt", { desc = "Go to 5th tab" })
	vim.keymap.set("n", "<A-6>", "6gt", { desc = "Go to 6th tab" })
	vim.keymap.set("n", "<A-7>", "7gt", { desc = "Go to 7th tab" })
	vim.keymap.set("n", "<A-8>", "8gt", { desc = "Go to 8th tab" })
	vim.keymap.set("n", "<A-9>", "9gt", { desc = "Go to 9th tab" })
	vim.keymap.set("n", "<A-0>", "<Cmd>tablast<CR>", { desc = "Go to last tab" })

	-- =====================================================================
	-- mini nvim
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("nvim-mini/mini.nvim") })

	if vim.g.have_nerd_font then
		require("mini.icons").setup()
		MiniIcons.mock_nvim_web_devicons()
	end

	-- Better Around/Inside textobjects
	--
	-- Examples:
	--  - va)  - [V]isually select [A]round [)]paren
	--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
	--  - ci'  - [C]hange [I]nside [']quote
	require("mini.ai").setup({
		-- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
		mappings = {
			around_next = "aa",
			inside_next = "ii",
		},
		n_lines = 500,
	})

	-- Add/delete/replace surroundings (brackets, quotes, etc.)
	--
	-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
	-- - sd'   - [S]urround [D]elete [']quotes
	-- - sr)'  - [S]urround [R]eplace [)] [']
	-- require("mini.surround").setup()

	-- Simple and easy statusline.
	--  You could remove this setup call if you don't like it,
	--  and try some other statusline plugin
	local statusline = require("mini.statusline")
	-- Set `use_icons` to true if you have a Nerd Font
	statusline.setup({ use_icons = vim.g.have_nerd_font })

	-- You can configure sections in the statusline by overriding their
	-- default behavior. For example, here we set the section for
	-- cursor location to LINE:COLUMN
	---@diagnostic disable-next-line: duplicate-set-field
	statusline.section_location = function()
		return "%2l:%-2v"
	end

	-- =====================================================================
	-- surround
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("kylechui/nvim-surround") })
	require("nvim-surround").setup({})

	-- =====================================================================
	-- multicursor
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("jake-stewart/multicursor.nvim") })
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

	-- =====================================================================
	-- navigation
	-- =====================================================================
	vim.pack.add({ utils.gh("christoomey/vim-tmux-navigator") })

	-- =====================================================================
	-- color highlight
	-- =====================================================================
	vim.pack.add({ utils.gh("brenoprata10/nvim-highlight-colors") })
	local highlighter = require("nvim-highlight-colors")
	highlighter.turnOff()
	vim.keymap.set("n", "<leader>tc", highlighter.toggle, { desc = "[T]oggle [C]olor Highlight" })
end

-- =====================================================================
-- LSP RELATED ENCHANCMENT
-- =====================================================================
do
	-- =====================================================================
	-- inline diagnostic
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("rachartier/tiny-inline-diagnostic.nvim") })
	require("tiny-inline-diagnostic").setup({
		signs = {
			left = "",
			right = "",
			diag = "",
			arrow = "    ",
			up_arrow = "    ",
			vertical = " │",
			vertical_end = " └",
		},
		blend = {
			factor = 0.1,
		},
		-- preset = "powerline",
	})

	-- =====================================================================
	-- document outline
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("hedyhli/outline.nvim") })
	require("outline").setup({
		outline_window = {
			position = "left",
			width = 27,
		},
	})
	vim.keymap.set("n", "<A-q>", "<cmd>Outline<CR>", { desc = "Toggle Outline" })

	-- =====================================================================
	-- lsp-kind
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("onsails/lspkind.nvim") })

	-- =====================================================================
	-- lsp-lens
	-- ---------------------------------------------------------------------
	vim.pack.add({ utils.gh("VidocqH/lsp-lens.nvim") })
	require("lsp-lens").setup({})
	vim.keymap.set("n", "<leader>ll", "<CMD>LspLensToggle<CR>", { desc = "toggle lsp lens" })
end
