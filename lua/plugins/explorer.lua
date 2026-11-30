local function on_attach(bufnr)
	local api = require("nvim-tree.api")

	local function opts(desc)
		return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
	end

	local function vsplit_preview()
		local node = api.tree.get_node_under_cursor()

		if not node then
			return
		end
		if node.nodes then
			api.node.open.edit()
		else
			api.node.open.vertical()
		end

		api.tree.focus()
	end

	api.config.mappings.default_on_attach(bufnr)

	vim.keymap.set("n", "l", api.node.open.preview, opts("Edit Or Open"))
	vim.keymap.set("n", "L", vsplit_preview, opts("Vsplit Preview"))
	vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close"))
	vim.keymap.set("n", "<Esc>", api.tree.close, opts("Close"))
	vim.keymap.set("n", "H", api.tree.collapse_all, opts("Collapse All"))
	vim.keymap.set("n", "<leader>h", api.tree.toggle_help, opts("Help"))
end

local HEIGHT_RATIO = 0.8
local WIDTH_RATIO = 0.6

return {
	"nvim-tree/nvim-tree.lua",
	lazy = false,
	dependencies = { "nvim-mini/mini.icons" },
	init = function()
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1
	end,
	keys = {
		{ "<A-e>", "<cmd>NvimTreeFindFileToggle<CR>", desc = "Toggle file explorer on current file" },
	},
	opts = {
		disable_netrw = true,
		hijack_netrw = false,
		view = {
			float = {
				enable = true,
				open_win_config = function()
					local columns = vim.o.columns
					local lines = vim.o.lines - vim.o.cmdheight
					local width = math.max(1, math.floor(columns * WIDTH_RATIO))
					local height = math.max(1, math.floor(lines * HEIGHT_RATIO))
					return {
						relative = "editor",
						border = "shadow",
						row = math.floor((lines - height) / 2),
						col = math.floor((columns - width) / 2),
						width = width,
						height = height,
					}
				end,
			},
			width = function()
				return math.floor(vim.opt.columns:get() * WIDTH_RATIO)
			end,
		},
		renderer = {
			indent_markers = {
				enable = true,
			},
			icons = {
				glyphs = {
					folder = {
						arrow_closed = "",
						arrow_open = "",
					},
				},
			},
		},
		actions = {
			open_file = {
				window_picker = {
					enable = false,
				},
			},
		},
		filters = {
			custom = {
				".DS_Store",
				"^.git$",
				"*.aux",
				"*.fdb_latexmk",
				"*.fls",
				"*.lof",
				"*.idx",
				"*.ilg",
				"*.thm",
				"*.toc",
				"*.ist",
				"*.bst",
				"*.log",
				"*.ind",
				"*/*.aux",
				"*.xdv",
				"*.out",
				"main.synctex.gz",
				"*.bbl",
				"*.blg",
				"*.acn",
				"*.glo",
				"*.mst",
				"*.xml",
			},
		},
		git = {
			ignore = false,
		},
		on_attach = on_attach,
	},
	config = function(_, opts)
		require("nvim-tree").setup(opts)

		vim.api.nvim_create_autocmd("BufEnter", {
			group = vim.api.nvim_create_augroup("NvimTreeClose", { clear = true }),
			callback = function()
				local layout = vim.fn.winlayout()
				if layout[1] == "leaf" and vim.bo[vim.api.nvim_win_get_buf(layout[2])].filetype == "NvimTree" then
					vim.cmd.quit()
				end
			end,
		})
	end,
}
