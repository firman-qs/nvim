local group = vim.api.nvim_create_augroup("Editor", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	callback = function()
		vim.hl.on_yank()
	end,
})

local terminal_background_set = false
vim.api.nvim_create_autocmd({ "UIEnter", "ColorScheme" }, {
	group = group,
	callback = function()
		if vim.uv.guess_handle(1) ~= "tty" then
			return
		end
		local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
		if normal.bg then
			io.write(("\027]11;#%06x\027\\"):format(normal.bg))
			terminal_background_set = true
		elseif terminal_background_set then
			io.write("\027]111\027\\")
			terminal_background_set = false
		end
	end,
})

vim.api.nvim_create_autocmd("UILeave", {
	group = group,
	callback = function()
		if terminal_background_set then
			io.write("\027]111\027\\")
			terminal_background_set = false
		end
	end,
})

vim.api.nvim_create_autocmd("OptionSet", {
	group = group,
	pattern = "formatexpr",
	callback = function(event)
		local buf = event.buf
		if vim.bo[buf].filetype == "typst" and vim.bo[buf].formatexpr ~= "" then
			vim.schedule(function()
				if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == "typst" then
					vim.bo[buf].formatexpr = ""
				end
			end)
		end
	end,
})
