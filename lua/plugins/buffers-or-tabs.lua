return {
	-- {
	-- 	"matbme/JABS.nvim",
	-- 	config = function()
	-- 		require("jabs").setup({
	-- 			-- Options for the main window
	-- 			position = { "center", "center" }, -- position = {'<position_x>', '<position_y>'} | <position_x> left, center, right,
	-- 			--                                             <position_y> top, center, bottom
	-- 			-- Default {'right', 'bottom'}
	--
	-- 			relative = "editor", -- win, editor, cursor. Default win
	-- 			clip_popup_size = false, -- clips the popup size to the win (or editor) size. Default true
	--
	-- 			width = 70, -- default 50
	-- 			height = 15, -- default 10
	-- 			border = "none", -- none, single, double, rounded, solid, shadow, (or an array or chars). Default shadow
	--
	-- 			offset = { -- window position offset
	-- 				top = 0, -- default 0
	-- 				bottom = 0, -- default 0
	-- 				left = 0, -- default 0
	-- 				right = 0, -- default 0
	-- 			},
	--
	-- 			sort_mru = true, -- Sort buffers by most recently used (true or false). Default false
	-- 			split_filename = true, -- Split filename into separate components for name and path. Default false
	-- 			split_filename_path_width = 20, -- If split_filename is true, how wide the column for the path is supposed to be, Default 0 (don't show path)
	--
	-- 			-- Options for preview window
	-- 			preview_position = "top", -- top, bottom, left, right. Default top
	-- 			preview = {
	-- 				width = 40, -- default 70
	-- 				height = 60, -- default 30
	-- 				border = "single", -- none, single, double, rounded, solid, shadow, (or an array or chars). Default double
	-- 			},
	--
	-- 			-- Default highlights (must be a valid :highlight)
	-- 			highlight = {
	-- 				current = "Title", -- default StatusLine
	-- 				hidden = "StatusLineNC", -- default ModeMsg
	-- 				split = "WarningMsg", -- default StatusLine
	-- 				alternate = "StatusLine", -- default WarningMsg
	-- 			},
	--
	-- 			-- Default symbols
	-- 			symbols = {
	-- 				current = "C", -- default 
	-- 				split = "S", -- default 
	-- 				alternate = "A", -- default 
	-- 				hidden = "H", -- default ﬘
	-- 				locked = "L", -- default 
	-- 				ro = "R", -- default 
	-- 				edited = "E", -- default 
	-- 				terminal = "T", -- default 
	-- 				default_file = "D", -- Filetype icon if not present in nvim-web-devicons. Default 
	-- 				terminal_symbol = ">_", -- Filetype icon for a terminal split. Default 
	-- 			},
	--
	-- 			-- Keymaps
	-- 			keymap = {
	-- 				close = "<c-d>", -- Close buffer. Default D
	-- 				jump = "<cr>", -- Jump to buffer. Default <cr>
	-- 				h_split = "h", -- Horizontally split buffer. Default s
	-- 				v_split = "v", -- Vertically split buffer. Default v
	-- 				preview = "p", -- Open buffer preview. Default P
	-- 			},
	--
	-- 			-- Whether to use nvim-web-devicons next to filenames
	-- 			use_devicons = false, -- true or false. Default true
	-- 		})
	-- 		vim.keymap.set("n", "<leader>.", "<Cmd>:JABSOpen<cr>")
	-- 	end,
	-- },
	-- {
	-- 	"crispgm/nvim-tabline",
	-- 	dependencies = { "nvim-tree/nvim-web-devicons" }, -- optional
	-- 	config = function()
	-- 		require("tabline").setup({
	-- 			show_index = true, -- show tab index
	-- 			show_modify = true, -- show buffer modification indicator
	-- 			show_icon = true, -- show file extension icon
	-- 			fnamemodify = ":t", -- file name modifier string
	-- 			-- can be a function to modify buffer name
	-- 			modify_indicator = "[+]", -- modify indicator
	-- 			no_name = "No name", -- no name buffer name
	-- 			brackets = { "[", "]" }, -- file name brackets surrounding
	-- 			inactive_tab_max_length = 0, -- max length of inactive tab titles, 0 to ignore
	-- 		})
	-- 		vim.keymap.set("n", "<C-t>", "<Cmd>tabnew<CR>", { desc = "New Tab" })
	-- 		vim.keymap.set("n", "<C-w>", "<Cmd>tabclose<CR>", { desc = "Kill Current Tab" })
	-- 		vim.keymap.set("n", "<A-,>", "<Cmd>tabprevious<CR>", { desc = "Next Tab" })
	-- 		vim.keymap.set("n", "<A-.>", "<Cmd>tabnext<CR>", { desc = "Previous Tab" })
	-- 		vim.keymap.set("n", "H", "<Cmd>tabmove -1<CR>", { desc = "Swap with Next Tab" })
	-- 		vim.keymap.set("n", "L", "<Cmd>tabmove +1<CR>", { desc = "Swap with Previous Tab" })
	-- 		vim.keymap.set("n", "<A-1>", "1gt", { desc = "Go to 1st tab" })
	-- 		vim.keymap.set("n", "<A-2>", "2gt", { desc = "Go to 2nd tab" })
	-- 		vim.keymap.set("n", "<A-3>", "3gt", { desc = "Go to 3rd tab" })
	-- 		vim.keymap.set("n", "<A-4>", "4gt", { desc = "Go to 4th tab" })
	-- 		vim.keymap.set("n", "<A-5>", "5gt", { desc = "Go to 5th tab" })
	-- 		vim.keymap.set("n", "<A-6>", "6gt", { desc = "Go to 6th tab" })
	-- 		vim.keymap.set("n", "<A-7>", "7gt", { desc = "Go to 7th tab" })
	-- 		vim.keymap.set("n", "<A-8>", "8gt", { desc = "Go to 8th tab" })
	-- 		vim.keymap.set("n", "<A-9>", "9gt", { desc = "Go to 9th tab" })
	-- 		vim.keymap.set("n", "<A-0>", "<Cmd>tablast<CR>", { desc = "Go to last tab" })
	-- 	end,
	-- },
	-- {
	-- 	"akinsho/bufferline.nvim",
	-- 	version = "*",
	-- 	dependencies = "nvim-tree/nvim-web-devicons",
	-- 	config = function()
	-- 		local bufferline = require("bufferline")
	-- 		bufferline.setup({
	-- 			options = {
	-- 				mode = "buffers",
	-- 				middle_mouse_command = "bdelete! %d",
	-- 				style_preset = {
	-- 					bufferline.style_preset.no_italic,
	-- 					bufferline.style_preset.no_bold,
	-- 				},
	-- 				indicator = {
	-- 					style = "none",
	-- 				},
	-- 				left_trunc_marker = "",
	-- 				right_trunc_marker = "",
	-- 				max_name_length = 18,
	-- 				max_prefix_length = 15, -- prefix used when a buffer is de-duplicated
	-- 				tab_size = 18,
	-- 			},
	-- 		})
	-- 		vim.keymap.set("n", "<A-1>", "<Cmd>BufferLineGoToBuffer 1<CR>", { desc = "Go to buffer 1" })
	-- 		vim.keymap.set("n", "<A-2>", "<Cmd>BufferLineGoToBuffer 2<CR>", { desc = "Go to buffer 2" })
	-- 		vim.keymap.set("n", "<A-3>", "<Cmd>BufferLineGoToBuffer 3<CR>", { desc = "Go to buffer 3" })
	-- 		vim.keymap.set("n", "<A-4>", "<Cmd>BufferLineGoToBuffer 4<CR>", { desc = "Go to buffer 4" })
	-- 		vim.keymap.set("n", "<A-5>", "<Cmd>BufferLineGoToBuffer 5<CR>", { desc = "Go to buffer 5" })
	-- 		vim.keymap.set("n", "<A-6>", "<Cmd>BufferLineGoToBuffer 6<CR>", { desc = "Go to buffer 6" })
	-- 		vim.keymap.set("n", "<A-7>", "<Cmd>BufferLineGoToBuffer 7<CR>", { desc = "Go to buffer 7" })
	-- 		vim.keymap.set("n", "<A-8>", "<Cmd>BufferLineGoToBuffer 8<CR>", { desc = "Go to buffer 8" })
	-- 		vim.keymap.set("n", "<A-9>", "<Cmd>BufferLineGoToBuffer 9<CR>", { desc = "Go to buffer 9" })
	-- 		vim.keymap.set("n", "<A-0>", "<Cmd>BufferLineGoToBuffer 0<CR>", { desc = "Go to buffer -1 (last)" })
	-- 		vim.keymap.set("n", "L", "<Cmd>BufferLineMoveNext<CR>", { desc = "swap to next buffer" })
	-- 		vim.keymap.set("n", "H", "<Cmd>BufferLineMovePrev<CR>", { desc = "swap to prev buffer" })
	-- 		vim.keymap.set("n", "<A-,>", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Go to prev buffer" })
	-- 		vim.keymap.set("n", "<A-.>", "<Cmd>BufferLineCycleNext<CR>", { desc = "Go to next buffer" })
	-- 	end,
	-- },
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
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
		end,
	},
}
