return {
	{ -- Status bar controller
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"arkav/lualine-lsp-progress",
		},
		config = function()
			require("lualine").setup({
				options = {
					globalstatus = true,
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },
					always_divide_middle = true,
					-- theme = {
					-- 	insert = {
					-- 		a = { bg = "#FF9E3B", fg = "#1C1C1C" },
					-- 		b = { bg = "#282727", fg = "#FF9E3B" },
					-- 	},
					-- 	normal = {
					-- 		a = { bg = "#949FB5", fg = "#1C1C1C" },
					-- 		b = { bg = "#282727", fg = "#9e9e9e" },
					-- 		c = { bg = "#282727", fg = "#9e9e9e" },
					-- 		z = { bg = "#282727", fg = "#9e9e9e" },
					-- 	},
					-- 	visual = {
					-- 		a = { bg = "#6690aa", fg = "#1C1C1C" },
					-- 		b = { bg = "#282727", fg = "#9e9e9e" },
					-- 	},
					-- },
				},
				sections = {
					lualine_a = {
						{
							"mode",
							fmt = function(mode)
								local modes = {
									["NORMAL"] = "󰣇 NL",
									["O-PENDING"] = "󰣇 OP",
									["VISUAL"] = "󰣇 VS",
									["V-LINE"] = "󰣇 VL",
									["V-BLOCK"] = "󰣇 VB",
									["SELECT"] = "󰣇 SE",
									["S-LINE"] = "󰣇 SL",
									["S-BLOCK"] = "󰣇 SB",
									["INSERT"] = "󰣇 IN",
									["REPLACE"] = "󰣇 RP",
									["V-REPLACE"] = "󰣇 VR",
									["COMMAND"] = "󰣇 CM",
									["EX"] = "󰣇 EX",
									["MORE"] = "󰣇 MR",
									["CONFIRM"] = "󰣇 CF",
									["SHELL"] = "󰣇 SH",
									["TERMINAL"] = "TM",
								}
								return modes[mode] or mode
							end,
						},
					},
					lualine_b = {
						{
							function()
								local projectName = vim.fs.basename(vim.fn.getcwd())
								local firstChars = {}
								for str in string.gmatch(projectName, "([^-_,%s.]+)") do
									table.insert(firstChars, string.upper(string.sub(str, 1, 1)))
								end
								return ""
									.. (firstChars[1] or "")
									.. (
										#firstChars > 1 and firstChars[#firstChars]
										or string.upper(string.sub(projectName, 2, 2))
										or ""
									)
							end,
							padding = { left = 1, right = 0 },
						},
						{
							function()
								local type = vim.bo.binary and "=" or "-"
								local fmt_id = { unix = ":", dos = "\\", mac = "/" }
								local status = "--"
								if not vim.bo.modifiable or vim.bo.readonly then
									status = "%%%%"
								elseif vim.bo.modified then
									status = "**"
								end
								local fmt = fmt_id[vim.bo.fileformat]
								return string.format("%s%s%s-", type, fmt, status)
							end,
						},
						-- { -- Project name
						-- 	function()
						-- 		local cwd = vim.fn.getcwd()
						-- 		local devpath = vim.fn.fnamemodify("~/Developer", ":p")
						--
						-- 		if cwd:find(devpath, 1, true) == 1 then
						-- 			local name = vim.fs.basename(cwd)
						-- 			local code = vim.fs.basename(vim.fs.dirname(cwd))
						-- 			local account = vim.fs.basename(vim.fs.dirname(vim.fn.fnamemodify(cwd, ":h")))
						--
						-- 			return account .. "" .. (tonumber(code) or code) .. " " .. name
						-- 		else
						-- 			return vim.fs.basename(cwd)
						-- 		end
						-- 	end,
						-- },
					},
					lualine_c = {
						"branch",
						-- {
						-- 	"filename",
						-- 	file_status = true,
						-- 	newfile_status = true,
						-- 	path = 1, -- Show relative path
						-- 	symbols = { newfile = "[new]", unnamed = "[no name]" },
						-- 	fmt = function(name, _)
						-- 		local filePath, rest = name:match("(.+)%s*(%[*.*%]*)")
						-- 		local parentPath = vim.fn.fnamemodify(filePath, ":h")
						-- 		local fileName = vim.fs.basename(filePath)
						--
						-- 		if string.match(name, "term://.*toggleterm#.*") then
						-- 			local terms = require("toggleterm.terminal").get_all()
						-- 			local term = require("toggleterm.terminal").get(tonumber(vim.b.toggle_number))
						-- 			local termid = term and term.id or ""
						-- 			local termname = term and termid .. ": " .. (term:_display_name()) or ""
						-- 			return "term " .. termname .. " (" .. #terms .. ") " .. (rest or "")
						-- 		end
						-- 		if string.match(name, "term://.*") then
						-- 			local path_parts = vim.fn.split(vim.fn.expand("%"), ":")
						-- 			local last = path_parts[#path_parts]
						-- 			if type(last) == "string" and last ~= "" then
						-- 				return last and "term " .. last
						-- 			end
						-- 		end
						--
						-- 		local shorten_after = math.floor(vim.o.columns / 238 * 70)
						-- 		if string.len(filePath) > shorten_after then
						-- 			local rightPart = vim.fs.basename(parentPath) .. "/" .. fileName
						-- 			local leftPart = string.sub(filePath, 1, shorten_after - string.len(rightPart))
						-- 			return leftPart .. "../" .. rightPart .. " " .. (rest or "")
						-- 		else
						-- 			return filePath .. " " .. (rest or "")
						-- 		end
						-- 	end,
						-- 	-- color = function(_)
						-- 	-- 	return vim.b.custom_git_status_hl or "Custom_TabSel"
						-- 	-- end,
						-- },
						{
							"filename",
							file_status = true, -- Displays file status (readonly status, modified status)
							newfile_status = false, -- Display new file status (new file means no write after created)
							path = 1, -- 0: Just the filename
							-- 1: Relative path
							-- 2: Absolute path
							-- 3: Absolute path, with tilde as the home directory
							-- 4: Filename and parent dir, with tilde as the home directory

							shorting_target = 40, -- Shortens path to leave 40 spaces in the window
							-- for other components. (terrible name, any suggestions?)
							symbols = {
								modified = "[+]", -- Text to show when the file is modified.
								readonly = "[-]", -- Text to show when the file is non-modifiable or readonly.
								unnamed = "[No Name]", -- Text to show for unnamed buffers.
								newfile = "[New]", -- Text to show for newly created file before first write
							},
						},
						{
							"navic",

							-- Component specific options
							color_correction = "dynamic", -- Can be nil, "static" or "dynamic". This option is useful only when you have highlights enabled.
							-- Many colorschemes don't define same backgroud for nvim-navic as their lualine statusline backgroud.
							-- Setting it to "static" will perform a adjustment once when the component is being setup. This should
							--   be enough when the lualine section isn't changing colors based on the mode.
							-- Setting it to "dynamic" will keep updating the highlights according to the current modes colors for
							--   the current section.

							navic_opts = {
								click = true,
								separator = "  ",
								highlight = true,
							}, -- lua table with same format as setup's option. All options except "lsp" options take effect when set here.
						},
					},
					lualine_x = {
						{ "lsp_progress" },
						{ "diagnostics" },
						{
							"overseer",
							label = "", -- Prefix for task counts
							colored = true, -- Color the task icons and counts
							unique = false, -- Unique-ify non-running task count by name
							name = nil, -- List of task names to search for
							name_not = false, -- When true, invert the name search
							status = nil, -- List of task statuses to display
							status_not = false, -- When true, invert the status search
						},
						"searchcount",
						{
							"filetype",
							padding = { left = 0, right = 1 },
							icon_only = false,
						},
						{
							"progress",
							padding = { left = 0, right = 1 },
						},
						{
							"location",
							padding = { left = 0, right = 1 },
						},
					},
					lualine_y = {},
					lualine_z = {
						{
							-- function()
							-- 	return "󰣇 "
							-- end,
						},
						-- {
						-- 	"mode",
						-- 	fmt = function(mode)
						-- 		local modes = {
						-- 			["NORMAL"] = "NORM",
						-- 			["O-PENDING"] = "OPND",
						-- 			["VISUAL"] = "VISU",
						-- 			["V-LINE"] = "VISL",
						-- 			["V-BLOCK"] = "VISB",
						-- 			["SELECT"] = "SELE",
						-- 			["S-LINE"] = "SELL",
						-- 			["S-BLOCK"] = "SELB",
						-- 			["INSERT"] = "INSE",
						-- 			["REPLACE"] = "RPLC",
						-- 			["V-REPLACE"] = "VRPL",
						-- 			["COMMAND"] = "COMM",
						-- 			["EX"] = "ExEC",
						-- 			["MORE"] = "MORE",
						-- 			["CONFIRM"] = "CONF",
						-- 			["SHELL"] = "SHEL",
						-- 			["TERMINAL"] = "TERM",
						-- 		}
						-- 		return modes[mode] or mode
						-- 	end,
						-- },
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
			})
		end,
	},
	-- {
	-- 	"eduardo-antunes/plainline",
	-- 	config = function()
	-- 		local plainline = require("plainline")
	-- 		plainline.setup({
	-- 			-- sections = {
	-- 			-- 	left = { "mode", "branch", "name", "diagnostics" },
	-- 			-- 	right = { "macro", "filetype", "fileformat", "percentage", "position" },
	-- 			-- },
	-- 			-- inactive_sections = {
	-- 			-- 	left = { "path" },
	-- 			-- 	-- right = { "percentage" },
	-- 			-- 	right = {},
	-- 			-- },
	-- 			-- -- separator = " │ ",
	-- 			-- separator = "::",
	-- 			sections = {
	-- 				left = {
	-- 					"emacs_status",
	-- 					"branch",
	-- 					"emacs_position",
	-- 					"name",
	-- 					"diagnostics",
	-- 					-- "emacs_name",
	-- 					-- "emacs_percentage",
	-- 					-- "emacs_branch",
	-- 					-- "emacs_mode",
	-- 				},
	-- 				right = {
	-- 					"macro",
	-- 					"fileformat",
	-- 					"percentage",
	-- 				},
	-- 			},
	-- 			inactive_sections = {
	-- 				left = { "path" },
	-- 				-- right = { "percentage" },
	-- 				right = {},
	-- 			},
	-- 			separator = "::",
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	"fionn/baseline",
	-- 	config = function()
	-- 		require("baseline").setup({
	-- 			modes = { n = "Normal" },
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	"strash/everybody-wants-that-line.nvim",
	-- 	config = function()
	-- 		require("everybody-wants-that-line").setup({
	-- 			separator = "::",
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	-- Calls `require('slimline').setup({})`
	-- 	"sschleemilch/slimline.nvim",
	-- 	config = function()
	-- 		require("slimline").setup({
	-- 			bold = false, -- makes primary parts and mode bold
	-- 			verbose_mode = false, -- Mode as single letter or as a word
	-- 			style = "fg", -- or "fg". Whether highlights should be applied to bg or fg of components
	-- 			mode_follow_style = true, -- Whether the mode color components should follow the style option
	-- 			workspace_diagnostics = false, -- Whether diagnostics should show workspace diagnostics instead of current buffer
	-- 			components = { -- Choose components and their location
	-- 				left = {
	-- 					"mode",
	-- 					"path",
	-- 					"git",
	-- 				},
	-- 				center = {},
	-- 				right = {
	-- 					"diagnostics",
	-- 					"filetype_lsp",
	-- 					"progress",
	-- 				},
	-- 			},
	-- 			spaces = {
	-- 				components = "::", -- string between components
	-- 				left = " ", -- string at the start of the line
	-- 				right = " ", -- string at the end of the line
	-- 			},
	-- 			sep = {
	-- 				hide = {
	-- 					first = true, -- hides the first separator
	-- 					last = true, -- hides the last separator
	-- 				},
	-- 				left = "", -- left separator of components
	-- 				right = "", -- right separator of components
	-- 			},
	-- 			hl = {
	-- 				modes = {
	-- 					normal = "Type", -- highlight base of modes
	-- 					insert = "Function",
	-- 					pending = "Boolean",
	-- 					visual = "Keyword",
	-- 					command = "String",
	-- 				},
	-- 				base = "Comment", -- highlight of everything in in between components
	-- 				primary = "Normal", -- highlight of primary parts (e.g. filename)
	-- 				secondary = "Comment", -- highlight of secondary parts (e.g. filepath)
	-- 			},
	-- 			icons = {
	-- 				diagnostics = {
	-- 					ERROR = " ",
	-- 					WARN = " ",
	-- 					HINT = " ",
	-- 					INFO = " ",
	-- 				},
	-- 				git = {
	-- 					branch = "",
	-- 				},
	-- 				folder = " ",
	-- 				lines = " ",
	-- 				recording = " ",
	-- 				buffer = {
	-- 					modified = "",
	-- 					read_only = "",
	-- 				},
	-- 			},
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	"sontungexpt/sttusline",
	-- 	dependencies = {
	-- 		"nvim-tree/nvim-web-devicons",
	-- 	},
	-- 	event = { "BufEnter" },
	-- 	config = function(_, opts)
	-- 		require("sttusline").setup({
	-- 			-- statusline_color = "#000000",
	-- 			statusline_color = "StatusLine",
	--
	-- 			-- | 1 | 2 | 3
	-- 			-- recommended: 3
	-- 			laststatus = 3,
	-- 			disabled = {
	-- 				filetypes = {
	-- 					-- "NvimTree",
	-- 					-- "lazy",
	-- 				},
	-- 				buftypes = {
	-- 					-- "terminal",
	-- 				},
	-- 			},
	-- 			components = {
	-- 				"mode",
	-- 				"filename",
	-- 				"git-branch",
	-- 				"git-diff",
	-- 				"%=",
	-- 				"diagnostics",
	-- 				"lsps-formatters",
	-- 				"copilot",
	-- 				"indent",
	-- 				"encoding",
	-- 				"pos-cursor",
	-- 				"pos-cursor-progress",
	-- 			},
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	"nvim-lualine/lualine.nvim",
	-- 	dependencies = { "nvim-tree/nvim-web-devicons" },
	-- 	config = function()
	-- 		require("lualine").setup({
	-- 			options = {
	-- 				icons_enabled = true,
	-- 				theme = "auto",
	-- 				-- component_separators = { left = "", right = "" },
	-- 				-- section_separators = { left = "", right = "" },
	-- 				component_separators = { left = "", right = "" },
	-- 				section_separators = { left = "", right = "" },
	-- 				disabled_filetypes = {
	-- 					statusline = {},
	-- 					winbar = {},
	-- 				},
	-- 				ignore_focus = {},
	-- 				always_divide_middle = true,
	-- 				always_show_tabline = true,
	-- 				globalstatus = false,
	-- 				refresh = {
	-- 					statusline = 100,
	-- 					tabline = 100,
	-- 					winbar = 100,
	-- 				},
	-- 			},
	-- 			sections = {
	-- 				lualine_a = { "mode" },
	-- 				lualine_b = { "branch", "diff", "diagnostics" },
	-- 				lualine_c = { "filename" },
	-- 				lualine_x = { "encoding", "fileformat", "filetype" },
	-- 				lualine_y = { "progress" },
	-- 				lualine_z = { "location" },
	-- 			},
	-- 			inactive_sections = {
	-- 				lualine_a = {},
	-- 				lualine_b = {},
	-- 				lualine_c = { "filename" },
	-- 				lualine_x = { "location" },
	-- 				lualine_y = {},
	-- 				lualine_z = {},
	-- 			},
	-- 			tabline = {},
	-- 			winbar = {},
	-- 			inactive_winbar = {},
	-- 			extensions = {},
	-- 		})
	-- 	end,
	-- },
}
