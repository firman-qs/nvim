local function attach(buf, language)
	if not vim.treesitter.language.add(language) then
		return false
	end

	vim.treesitter.start(buf, language)
	if vim.treesitter.query.get(language, "indents") then
		vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end
	return true
end

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local treesitter = require("nvim-treesitter")
			treesitter.setup()
			local available = {}
			for _, language in ipairs(treesitter.get_available()) do
				available[language] = true
			end
			local pending = {}

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("Treesitter", { clear = true }),
				callback = function(event)
					local language = vim.treesitter.language.get_lang(event.match)
					if not language or attach(event.buf, language) or not available[language] then
						return
					end

					local buffers = pending[language]
					if buffers then
						buffers[event.buf] = event.match
						return
					end
					buffers = { [event.buf] = event.match }
					pending[language] = buffers

					treesitter.install(language):await(function(err)
						vim.schedule(function()
							pending[language] = nil
							if err then
								return
							end
							for buf, filetype in pairs(buffers) do
								if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == filetype then
									attach(buf, language)
								end
							end
						end)
					end)
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		opts = { multiline_threshold = 2, trim_scope = "outer" },
	},
}
