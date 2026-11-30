local path = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy", "lazy.nvim")

if not vim.uv.fs_stat(path) then
	local output = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		path,
	})
	if vim.v.shell_error ~= 0 then
		error("Could not install lazy.nvim:\n" .. output)
	end
end

vim.opt.runtimepath:prepend(path)
require("lazy").setup({
	spec = { { import = "plugins" } },
	install = { colorscheme = { "habamax" } },
	rocks = { enabled = false },
	pkg = { enabled = false },
})
