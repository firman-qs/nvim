local checkout = vim.fn.expand("~/Projects/neovim-pkgs/rona.nvim")

return {
	"firman-qs/rona.nvim",
	dir = vim.uv.fs_stat(vim.fs.joinpath(checkout, "lua", "rona", "init.lua")) and checkout or nil,
	dependencies = { "rktjmp/lush.nvim" },
	lazy = false,
	priority = 1000,
}
