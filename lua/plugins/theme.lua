return {
	{
		"https://github.com/ceigh/vercel-theme.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd("colorscheme vercel")
		end,
	},
	-- {
	-- 	"ishan9299/modus-theme-vim",
	-- 	config = function()
	-- 		vim.g.modus_dim_inactive_window = 0
	-- 		vim.cmd("colorscheme modus-vivendi")
	-- 	end,
	-- },
	{
		"oxfist/night-owl.nvim",
		lazy = false, -- make sure we load this during startup if it is your main colorscheme
		priority = 1000, -- make sure to load this before all the other start plugins
		-- config = function()
		-- 	-- load the colorscheme here
		-- 	require("night-owl").setup()
		-- 	vim.cmd.colorscheme("night-owl")
		-- end,
	},
	{

		"oonamo/ef-themes.nvim",
		config = function()
			require("ef-themes").setup({
				light = "ef-spring", -- Ef-theme to select for light backgrounds
				dark = "ef-dark", -- Ef-theme to select for dark backgrounds
				transparent = false,
				styles = {
					-- Set specific styles for specific highlight groups
					-- Can be any valid attr-list value. See `:h nvim_set_hl`
					comments = { italic = false },
					keywords = { bold = false },
					functions = {},
					variables = {},

					diagnostic = "default", -- Can be "full"
					pickers = "default", -- Can be "borderless"
				},

				modules = {
					-- Enable/Disable highlights for a module
					-- See `h: EfThemes-modules` for the list of available modules
					blink = true,
					fzf = false,
					mini = true,
					semantic_tokens = false,
					snacks = false,
					treesitter = true,
				},

				--- Override any color from the ef-theme
				---@param colors Ef-Theme
				---@param name string
				on_colors = function(colors, name) end,

				--- Override specific highlights
				---@param highlights table
				---@param colors Ef-Theme
				---@param name string
				---@return table
				on_highlights = function(highlights, colors, name)
					-- Returns a table of highlights
					-- return {
					--   Normal = { fg = colors.fg_alt, bg = colors.bg_inactive }
					--   ObscurePlugin = { fg = colors.yellow_faint }
					-- }
				end,

				options = {
					compile = true, -- Whether to compile a theme
					compile_path = vim.fn.stdpath("cache") .. "/ef-themes", -- Directory in which to place compiled themes
				},
			})

			-- vim.cmd.colorscheme("ef-theme") -- or specify a theme like ef-elea-dark
		end,
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "auto", -- latte, frappe, macchiato, mocha
				background = { -- :h background
					light = "latte",
					dark = "mocha",
				},
				transparent_background = false, -- disables setting the background color.
				show_end_of_buffer = true, -- shows the '~' characters after the end of buffers
				term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
				dim_inactive = {
					enabled = true, -- dims the background color of inactive window
					shade = "dark",
					percentage = 0.5, -- percentage of the shade to apply to the inactive window
				},
				no_italic = false, -- Force no italic
				no_bold = false, -- Force no bold
				no_underline = false, -- Force no underline
				styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
					comments = { "italic" }, -- Change the style of comments
					conditionals = {},
					loops = {},
					functions = {},
					keywords = { "bold" },
					strings = {},
					variables = {},
					numbers = {},
					booleans = {},
					properties = {},
					types = {},
					operators = {},
					-- miscs = {}, -- Uncomment to turn off hard-coded styles
				},
				color_overrides = {},
				custom_highlights = {},
				default_integrations = true,
				integrations = {
					cmp = true,
					gitsigns = true,
					nvimtree = true,
					treesitter = true,
					notify = false,
					mini = {
						enabled = true,
						indentscope_color = "",
					},
					-- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
				},
			})

			-- setup must be called before loading
			-- vim.cmd.colorscheme("catppuccin")
		end,
	},
	{
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		lazy = false, -- make sure we load this during startup if it is your main colorscheme
		priority = 1000, -- make sure to load this before all the other start plugins
		config = function()
			require("github-theme").setup({
				options = {
					-- Compiled file's destination location
					compile_path = vim.fn.stdpath("cache") .. "/github-theme",
					compile_file_suffix = "_compiled", -- Compiled file suffix
					hide_end_of_buffer = true, -- Hide the '~' character at the end of the buffer for a cleaner look
					hide_nc_statusline = true, -- Override the underline style for non-active statuslines
					transparent = false, -- Disable setting bg (make neovim's background transparent)
					terminal_colors = false, -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
					dim_inactive = false, -- Non focused panes set to alternative background
					module_default = true, -- Default enable value for modules
					styles = { -- Style to be applied to different syntax groups
						comments = "NONE", -- Value is any valid attr-list value `:help attr-list`
						functions = "NONE",
						keywords = "NONE",
						variables = "NONE",
						conditionals = "NONE",
						constants = "NONE",
						numbers = "NONE",
						operators = "NONE",
						strings = "NONE",
						types = "NONE",
					},
					inverse = { -- Inverse highlight for different types
						match_paren = false,
						visual = true,
						search = true,
					},
					darken = { -- Darken floating windows and sidebar-like windows
						floats = true,
						sidebars = {
							enable = true,
							list = {}, -- Apply dark background to specific windows
						},
					},
					modules = { -- List of various plugins and additional options
						-- ...
					},
				},
				palettes = {},
				specs = {},
				groups = {},
			})
			-- vim.cmd("colorscheme github_dark_default")
		end,
	},
	{
		"aktersnurra/no-clown-fiesta.nvim",
		-- config = function()
		-- 	require("no-clown-fiesta").setup({})
		-- vim.cmd([[colorscheme no-clown-fiesta]])
		-- end,
	},
	{
		"bettervim/yugen.nvim",
	},
	{
		"Biscuit-Theme/nvim",
	},
	{
		"neanias/everforest-nvim",
		version = false,
		lazy = false,
		priority = 1000, -- make sure to load this before all the other start plugins
		-- Optional; default configuration will be used if setup isn't called.
		-- config = function()
		-- 	require("everforest").setup({})
		-- 	require("everforest").load()
		-- end,
	},
	{
		"slugbyte/lackluster.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"cdmill/neomodern.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("neomodern").setup({
				-- theme = "coffeecat",
				cycle_theme_key = "<leader>tt",
				code_style = {
					comments = "none",
					conditionals = "none",
					functions = "none",
					keywords = "none",
					-- Markdown headings
					headings = "bold",
					operators = "none",
					keyword_return = "none",
					strings = "none",
					variables = "none",
				},
				plugin = {
					lualine = {
						-- Bold lualine_a sections
						bold = true,
						-- Don't set section/component backgrounds. Recommended to not set
						-- section/component separators.
						plain = false,
					},
					cmp = {
						-- Don't highlight lsp-kind items. Only the current selection will be highlighted.
						plain = false,
						-- Reverse lsp-kind items' highlights in cmp menu.
						reverse = false,
					},
					-- Options are 'borderless' or 'bordered'.
					telescope = "bordered",
				},
			})
			-- require("neomodern").load()
		end,
	},
	{
		"metalelf0/jellybeans-nvim",
		dependencies = "rktjmp/lush.nvim",
	},
	{
		"mikesmithgh/gruvsquirrel.nvim",
		lazy = false,
		priority = 1000,
		-- config = function()
		-- 	vim.cmd("colorscheme gruvsquirrel")
		-- end,
	},
	-- {
	-- 	"folke/tokyonight.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd("colorscheme tokyonight")
	-- 	end,
	-- },
	-- {
	-- 	"kvrohit/rasmus.nvim",
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.g.rasmus_italic_comments = false
	-- 		vim.g.rasmus_italic_functions = false
	-- 		vim.g.rasmus_italic_keywords = false
	-- 		vim.g.rasmus_italic_booleans = false
	-- 		vim.g.rasmus_italic_functions = false
	-- 		vim.g.rasmus_italic_variables = false
	-- 		vim.cmd([[colorscheme rasmus]])
	-- 	end,
	-- },
	{
		"mellow-theme/mellow.nvim",
	},
	-- {
	-- 	"RRethy/base16-nvim",
	-- 	-- config = function()
	-- 	-- 	-- vim.cmd("colorscheme everblush")
	-- 	-- end,
	-- },
	-- {
	-- 	"Everblush/nvim",
	-- 	name = "everblush",
	-- 	config = function()
	-- 		require("everblush").setup({
	-- 			-- override = {},
	-- 			transparent_background = false,
	-- 			nvim_tree = {
	-- 				contrast = false,
	-- 			},
	-- 		})
	-- 		vim.cmd("colorscheme everblush")
	-- 	end,
	-- },
	-- {
	-- 	"tjdevries/colorbuddy.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd("colorscheme gruvbuddy")
	-- 	end,
	-- },
	-- {
	-- 	"wnkz/monoglow.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd.colorscheme("monoglow")
	-- 	end,
	-- },
	-- {
	-- 	"ferdinandrau/lavish.nvim",
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("lavish").apply()
	-- 		vim.cmd.colorscheme("lavish")
	-- 	end,
	-- },
	-- {
	-- 	"cpwrs/americano.nvim",
	-- 	config = function()
	-- 		require("americano").setup({
	-- 			terminal = true, -- Set terminal colors
	-- 			overrides = {}, -- Override americano highlight groups
	-- 		})
	-- 		vim.cmd.colorscheme("americano")
	-- 	end,
	-- },
	-- {
	-- 	"maxmx03/fluoromachine.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		local fm = require("fluoromachine")
	-- 		fm.setup({
	-- 			theme = "fluoromachine",
	-- 			brightness = 0.05,
	-- 			glow = true,
	-- 			transparent = true,
	-- 			styles = {
	-- 				comments = {},
	-- 				functions = {},
	-- 				variables = {},
	-- 				numbers = {},
	-- 				constants = {},
	-- 				parameters = {},
	-- 				keywords = {},
	-- 				types = {},
	-- 			},
	-- 			colors = {},
	-- 			overrides = {},
	-- 			plugins = {
	-- 				bufferline = true,
	-- 				cmp = true,
	-- 				dashboard = true,
	-- 				editor = true,
	-- 				gitsign = true,
	-- 				hop = true,
	-- 				ibl = true,
	-- 				illuminate = true,
	-- 				lazy = true,
	-- 				minicursor = true,
	-- 				ministarter = true,
	-- 				minitabline = true,
	-- 				ministatusline = true,
	-- 				navic = true,
	-- 				neogit = true,
	-- 				neotree = true,
	-- 				noice = true,
	-- 				notify = true,
	-- 				lspconfig = true,
	-- 				syntax = true,
	-- 				telescope = true,
	-- 				treesitter = true,
	-- 				tree = true,
	-- 				wk = true,
	-- 			},
	-- 		})
	-- 		vim.cmd.colorscheme("fluoromachine")
	-- 	end,
	-- },
	-- {
	-- 	"lmantw/themify.nvim",
	-- 	dependencies = "rktjmp/lush.nvim",
	-- 	lazy = false,
	-- 	priority = 999,
	-- 	config = function()
	-- 		vim.o.background = "dark"
	-- 		require("themify").setup({
	-- 			{
	-- 				"briones-gabriel/darcula-solid.nvim",
	-- 			},
	-- 			{
	-- 				"ishan9299/modus-theme-vim",
	-- 				config = function()
	-- 					vim.g.modus_dim_inactive_window = 0
	-- 				end,
	-- 			},
	-- 			"sho-87/kanagawa-paper.nvim",
	-- 			{
	-- 				"comfysage/evergarden",
	-- 				branch = "mega",
	-- 			},
	-- 			{
	-- 				"talha-akram/noctis.nvim",
	-- 			},
	-- 			{
	-- 				"yorik1984/newpaper.nvim",
	-- 				config = function()
	-- 					require("newpaper").setup({
	-- 						style = "dark",
	-- 					})
	-- 				end,
	-- 			},
	--
	-- 			-- Built-in colorschemes are also supported.
	-- 			-- (Also works with any colorschemes that are installed via other plugin manager, just make sure the colorscheme is loaded before Themify is loaded.)
	-- 			"default",
	-- 		})
	--
	-- 		vim.keymap.set("n", "<leader>ht", "<Cmd>Themify<cr>", { desc = "change theme" })
	-- 	end,
	-- },
	-- {
	-- 	"yorik1984/newpaper.nvim",
	-- 	config = function()
	-- 		require("newpaper").setup({
	-- 			style = "dark",
	-- 		})
	-- 		vim.cmd.colorscheme("newpaper")
	-- 	end,
	-- },
	{
		"AlexvZyl/nordic.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("nordic").setup({
				reduced_blue = true,
				bold_keywords = false,
				italic_comments = false,
			})

			-- vim.cmd.colorscheme("nordic")
		end,
	},
	-- {
	-- 	"judaew/ronny.nvim",
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("ronny").setup({
	-- 			display = {
	-- 				-- Enable original Monokai colors
	-- 				monokai_original = false,
	-- 				-- Highlight only LineNr (current line number) for cursorline
	-- 				-- option. This also enables cursorline (:set cursorline)
	-- 				only_CursorLineNr = true,
	-- 				-- Highlight LineNr for relativenumbers. This also enables
	-- 				-- relativenumbers option (:set relativenumbers)
	-- 				hi_relativenumber = false,
	-- 				-- Highlight unfocused windows when using :split or :vsplit
	-- 				hi_unfocus_window = false,
	-- 				-- Highlight formatted @text (e.g., italic, strong) in yellow
	-- 				-- in addition to font attributes to make the text more visible
	-- 				hi_formatted_text = true,
	-- 				-- Highlight comment in italics
	-- 				hi_comment_italic = true,
	-- 			},
	-- 		})
	-- 		vim.cmd.colorscheme("ronny")
	-- 	end,
	-- },
	-- {
	-- 	"dasupradyumna/midnight.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("midnight").setup({})
	-- 		vim.cmd.colorscheme("midnight")
	-- 	end,
	-- },
	-- {
	-- 	"nyoom-engineering/oxocarbon.nvim",
	-- 	config = function()
	-- 		require("oxocarbon").setup({})
	-- 		vim.opt.background = "dark" -- set this to dark or light
	-- 		vim.cmd.colorscheme("oxocarbon")
	-- 	end,
	-- },
	-- {
	-- 	"gantoreno/nvim-gabriel",
	-- 	config = function()
	-- 		vim.cmd.colorscheme("gabriel")
	-- 	end,
	-- },
	{
		"uloco/bluloco.nvim",
		lazy = false,
		priority = 1000,
		dependencies = { "rktjmp/lush.nvim" },
		config = function()
			require("bluloco").setup({
				style = "auto", -- "auto" | "dark" | "light"
				transparent = false,
				italics = false,
				terminal = vim.fn.has("gui_running") == 1, -- bluoco colors are enabled in gui terminals per default.
				-- guicursor = true,
			})

			-- vim.opt.termguicolors = true
			-- vim.cmd("colorscheme bluloco")
		end,
	},
	-- {
	-- 	"Yazeed1s/oh-lucy.nvim",
	-- 	config = function()
	-- 		vim.cmd([[colorscheme oh-lucy]])
	-- 	end,
	-- },
	-- {
	-- 	"navarasu/onedark.nvim",
	-- 	config = function()
	-- 		require("onedark").setup({
	-- 			style = "darker",
	-- 			term_colors = false,
	-- 			code_style = {
	-- 				comments = "none",
	-- 				keywords = "none",
	-- 				functions = "none",
	-- 				strings = "none",
	-- 				variables = "none",
	-- 			},
	-- 		})
	-- 		require("onedark").load()
	-- 	end,
	-- },

	-- {
	-- 	"JaySandhu/xcode-vim",
	-- 	config = function()
	-- 		-- require("xcode-vim").setup({})
	-- 		vim.cmd([[colorscheme xcode]])
	-- 	end,
	-- },
	-- {
	-- 	"loctvl842/monokai-pro.nvim",
	-- 	config = function()
	-- 		require("monokai-pro").setup({
	-- 			transparent_background = true,
	-- 			terminal_colors = true,
	-- 			devicons = true, -- highlight the icons of `nvim-web-devicons`
	-- 			styles = {
	-- 				comment = { italic = false },
	-- 				keyword = { italic = false }, -- any other keyword
	-- 				type = { italic = false }, -- (preferred) int, long, char, etc
	-- 				storageclass = { italic = false }, -- static, register, volatile, etc
	-- 				structure = { italic = false }, -- struct, union, enum, etc
	-- 				parameter = { italic = false }, -- parameter pass in function
	-- 				annotation = { italic = false },
	-- 				tag_attribute = { italic = false }, -- attribute of tag in reactjs
	-- 			},
	-- 			filter = "ristretto", -- classic | octagon | pro | machine | ristretto | spectrum
	-- 			-- day_night = {
	-- 			-- 	enable = false, -- turn off by default
	-- 			-- 	day_filter = "pro", -- classic | octagon | pro | machine | ristretto | spectrum
	-- 			-- 	night_filter = "spectrum", -- classic | octagon | pro | machine | ristretto | spectrum
	-- 			-- },
	-- 		})
	-- 		vim.cmd([[colorscheme monokai-pro]])
	-- 	end,
	-- },
	-- {
	-- 	"Everblush/nvim",
	-- 	name = "everblush",
	-- 	config = function()
	-- 		require("everblush").setup({
	-- 			transparent_background = true,
	-- 		})
	-- 		vim.cmd("colorscheme everblush")
	-- 	end,
	-- },
	-- {
	-- 	"lalitmee/cobalt2.nvim",
	-- 	event = { "ColorSchemePre" }, -- if you want to lazy load
	-- 	dependencies = { "tjdevries/colorbuddy.nvim", tag = "v1.0.0" },
	-- 	init = function()
	-- 		require("colorbuddy").colorscheme("cobalt2")
	-- 	end,
	-- },
	-- {
	-- 	"lmburns/kimbox",
	-- 	lazy = false,
	-- 	config = function()
	-- 		require("kimbox").setup({
	-- 			style = "zinnwaldite",
	-- 		})
	-- 		vim.cmd("colorscheme kimbox")
	-- 	end,
	-- },
	-- {
	-- 	"craftzdog/solarized-osaka.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("solarized-osaka").setup({
	-- 			transparent = false,
	-- 			terminal_colors = false,
	-- 			dim_inactive = true,
	-- 		})
	-- 		vim.cmd([[colorscheme solarized-osaka]])
	-- 	end,
	-- },
	-- {
	-- 	"phha/zenburn.nvim",
	-- 	config = function()
	-- 		require("zenburn").setup()
	-- 		vim.cmd("colorscheme zenburn")
	-- 	end,
	-- },
	-- {
	-- 	"ofirgall/ofirkai.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("ofirkai").setup({
	-- 			theme = nil, -- Choose theme to use, available themes: 'dark_blue'
	-- 			remove_italics = true, -- Option to change all the italics style to none
	-- 		})
	-- 		vim.cmd("colorscheme ofirkai")
	-- 	end,
	-- },
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		config = function()
			-- Default options:
			require("gruvbox").setup({
				undercurl = true,
				underline = true,
				bold = false,
				italic = {
					strings = false,
					emphasis = false,
					comments = false,
					operators = false,
					folds = false,
				},
				dim_inactive = false,
				transparent_mode = true,
			})
			-- vim.cmd("colorscheme gruvbox")
		end,
	},
	-- {
	-- 	"f4z3r/gruvbox-material.nvim",
	-- 	name = "gruvbox-material",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("gruvbox-material").setup({
	-- 			italics = false, -- enable italics in general
	-- 			contrast = "medium", -- set contrast, can be any of "hard", "medium", "soft"
	-- 			comments = {
	-- 				italics = false, -- enable italic comments
	-- 			},
	-- 			background = {
	-- 				transparent = true, -- set the background to transparent
	-- 			},
	-- 			float = {
	-- 				force_background = false, -- force background on floats even when background.transparent is set
	-- 				background_color = nil, -- set color for float backgrounds. If nil, uses the default color set
	-- 				-- by the color scheme
	-- 			},
	-- 			signs = {
	-- 				highlight = true, -- whether to highlight signs
	-- 			},
	-- 			customize = nil, -- customize the theme in any way you desire, see below what this
	-- 			-- configuration accepts
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	"briones-gabriel/darcula-solid.nvim",
	-- 	dependencies = "rktjmp/lush.nvim",
	-- 	config = function()
	-- 		vim.cmd("colorscheme darcula-solid")
	-- 	end,
	-- },
	-- {
	-- 	"xiantang/darcula-dark.nvim",
	-- 	config = function()
	-- 		vim.cmd("colorscheme darcula-dark")
	-- 	end,
	-- },
	-- {
	-- 	"miikanissi/modus-themes.nvim",
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("modus-themes").setup({
	-- 			style = "modus_vivendi",
	-- 			-- variant = "deutranopia",
	-- 			transparent = false,
	-- 			dim_inactive = false,
	-- 			hide_inactive_statusline = false,
	-- 		})
	-- 		vim.cmd("colorscheme modus")
	-- 	end,
	-- },
	{
		"Mofiqul/vscode.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("vscode").setup({
				transparent = false,
				style = "dark",
				italic_comments = false,
				disable_nvimtree_bg = false,
			})
			-- vim.cmd("colorscheme vscode")
		end,
	},
	{
		"blazkowolf/gruber-darker.nvim",
		lazy = false,
		priority = 1000,
		-- config = function()
		-- 	vim.cmd("colorscheme gruber-darker")
		-- end,
	},
	{
		"zootedb0t/citruszest.nvim",
		lazy = false,
		priority = 1000,
		-- config = function()
		-- 	vim.cmd("colorscheme citruszest")
		-- end,
	},
	-- {
	-- 	"xero/miasma.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd("colorscheme miasma")
	-- 	end,
	-- },
	-- {
	-- 	"rebelot/kanagawa.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("kanagawa").setup({
	-- 			compile = true, -- enable compiling the colorscheme
	-- 			undercurl = true, -- enable undercurls
	-- 			commentStyle = { italic = false },
	-- 			functionStyle = {},
	-- 			-- keywordStyle = { italic = false },
	-- 			keywordStyle = { bold = true, italic = false },
	-- 			statementStyle = { bold = false, italic = false },
	-- 			typeStyle = {},
	-- 			colors = { -- add/modify theme and palette colors
	-- 				palette = {},
	-- 				theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
	-- 			},
	-- 			overrides = function(colors) -- add/modify highlights
	-- 				return {}
	-- 			end,
	-- 			dimInactive = true, -- dim inactive window `:h hl-NormalNC`
	-- 			terminalColors = true, -- define vim.g.terminal_color_{0,17}
	-- 			theme = "dragon", -- Load "wave" theme when 'background' option is not set
	-- 			background = { -- map the value of 'background' option to a theme
	-- 				dark = "dragon", -- try "dragon" !
	-- 				light = "lotus",
	-- 			},
	-- 			transparent = false, -- do not set background color
	-- 		})
	--
	-- 		vim.cmd.colorscheme("kanagawa")
	-- 	end,
	-- },
	-- {
	-- 	"folke/tokyonight.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("tokyonight").setup({
	-- 			-- style = "moon",
	-- 			dim_inactive = true,
	-- 			cache = true,
	-- 		})
	-- 		vim.cmd.colorscheme("tokyonight")
	-- 	end,
	-- },
	-- {
	-- 	"shaunsingh/nord.nvim",
	-- 	config = function()
	-- 		require("nord").set({})
	-- 		vim.g.nord_contrast = false
	-- 		vim.g.nord_borders = false
	-- 		vim.g.nord_disable_background = false
	-- 		vim.g.nord_italic = false
	-- 		vim.g.nord_uniform_diff_background = true
	-- 		vim.g.nord_bold = false
	-- 		vim.cmd.colorscheme("nord")
	-- 	end,
	-- },
	-- {
	-- 	"gmr458/cold.nvim",
	-- 	config = function()
	-- 		vim.cmd.colorscheme("cold")
	-- 	end,
	-- },
	-- {
	-- 	"sainnhe/gruvbox-material",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.g.gruvbox_material_transparent_background = 1
	-- 		-- vim.g.gruvbox_material_background = "hard"
	-- 		-- vim.g.gruvbox_material_foreground = "original"
	-- 		vim.g.gruvbox_material_enable_italic = false
	-- 		vim.cmd.colorscheme("gruvbox-material")
	-- 	end,
	-- },
	-- {
	-- 	"sainnhe/everforest",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		-- Optionally configure and load the colorscheme
	-- 		-- directly inside the plugin declaration.
	-- 		vim.g.everforest_enable_italic = false
	-- 		vim.g.everforest_better_perfomance = 1
	-- 		vim.g.everforest_background = "soft"
	-- 		vim.cmd.colorscheme("everforest")
	-- 	end,
	-- },
	-- {
	-- 	"polirritmico/monokai-nightasty.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("monokai-nightasty").setup({})
	-- 		vim.cmd("colorscheme monokai-nightasty")
	-- 	end,
	-- },
	-- {
	-- 	"ofirgall/ofirkai.nvim",
	-- 	config = function()
	-- 		require("ofirkai").setup({})
	-- 		vim.cmd("colorscheme ofirkai")
	-- 	end,
	-- },
	-- {
	-- 	"rockerBOO/boo-colorscheme-nvim",
	-- 	config = function()
	-- 		vim.cmd("colorscheme forest_stream")
	-- 	end,
	-- },
	-- {
	-- 	"projekt0n/caret.nvim",
	-- 	lazy = false, -- make sure we load this during startup if it is your main colorscheme
	-- 	priority = 1000, -- make sure to load this before all the other start plugins
	-- 	config = function()
	-- 		require("caret").setup({
	-- 			options = {
	-- 				transparent = true, -- Set to true to disable background setting
	-- 				inverted_signs = false, -- Controls inverted Signcolumn highlighting
	-- 				styles = { -- Define styles for various syntax groups
	-- 					bold = false,
	-- 					italic = false,
	-- 					strikethrough = true,
	-- 					undercurl = true,
	-- 					underline = true,
	-- 				},
	-- 				inverse = { -- Determines inverse highlights for different types
	-- 					match_paren = true,
	-- 					visual = false,
	-- 					search = true,
	-- 				},
	-- 			},
	-- 			mapping = { -- Configure key mappings
	-- 				toggle_bg = nil, -- Assign a specific key for toggling background
	-- 			},
	-- 			groups = {},
	-- 		})
	--
	-- 		vim.cmd("colorscheme caret")
	-- 	end,
	-- },
	{
		"rose-pine/neovim",
		name = "rose-pine",
		config = function()
			require("rose-pine").setup({
				styles = {
					bold = false,
					italic = false,
					transparency = false,
				},
			})
			-- vim.cmd("colorscheme roseprime")
		end,
	},
	-- {
	-- 	"ramojus/mellifluous.nvim",
	-- 	-- version = "v0.*", -- uncomment for stable config (some features might be missed if/when v1 comes out)
	-- 	config = function()
	-- 		require("mellifluous").setup({}) -- optional, see configuration section.
	-- 		vim.cmd("colorscheme mellifluous")
	-- 	end,
	-- },
	-- {
	-- 	"cranberry-clockworks/coal.nvim",
	-- 	priority = 1000, -- Make sure to load this before all the other start plugins.
	-- 	config = function()
	-- 		vim.cmd("colorscheme coal")
	-- 	end,
	-- },

	{
		"EdenEast/nightfox.nvim",
		priority = 1000, -- Make sure to load this before all the other start plugins.
		init = function()
			vim.cmd.hi("Comment gui=none")
			-- Default options
			require("nightfox").setup({
				options = {
					-- Compiled file's destination location
					compile_path = vim.fn.stdpath("cache") .. "/nightfox",
					compile_file_suffix = "_compiled", -- Compiled file suffix
					transparent = false, -- Disable setting background
					terminal_colors = true, -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
					dim_inactive = true, -- Non focused panes set to alternative background
					module_default = true, -- Default enable value for modules
					colorblind = {
						enable = true, -- Enable colorblind support
						simulate_only = false, -- Only show simulated colorblind colors and not diff shifted
						severity = {
							protan = 0, -- Severity [0,1] for protan (red)
							deutan = 1, -- Severity [0,1] for deutan (green)
							tritan = 0, -- Severity [0,1] for tritan (blue)
						},
					},
					styles = { -- Style to be applied to different syntax groups
						comments = "NONE", -- Value is any valid attr-list value `:help attr-list`
						conditionals = "NONE",
						constants = "NONE",
						functions = "NONE",
						keywords = "NONE",
						numbers = "NONE",
						operators = "NONE",
						strings = "NONE",
						types = "NONE",
						variables = "NONE",
					},
					inverse = { -- Inverse highlight for different types
						match_paren = true,
						visual = true,
						search = true,
					},
					modules = { -- List of various plugins and additional options
						-- ...
					},
				},
				palettes = {},
				specs = {},
				groups = {},
			})

			-- setup must be called before loading
			-- vim.cmd("colorscheme carbonfox")
		end,
	},
}
