vim.diagnostic.config({
	virtual_text = false,
	signs = true,
	underline = true,
	update_in_insert = true,
	severity_sort = true,
	float = { border = "rounded", source = true },
})

local attach = vim.api.nvim_create_augroup("LspKeymaps", { clear = true })
local highlight = vim.api.nvim_create_augroup("LspReferences", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
	group = attach,
	callback = function(event)
		local buf = event.buf

		local function map(keys, action, desc, mode)
			vim.keymap.set(mode or "n", keys, action, { buffer = buf, desc = "LSP: " .. desc })
		end

		local telescope = require("telescope.builtin")
		map("gd", telescope.lsp_definitions, "Definitions")
		map("grd", telescope.lsp_definitions, "Definitions")
		map("gr", telescope.lsp_references, "References")
		map("grr", telescope.lsp_references, "References")
		map("gI", telescope.lsp_implementations, "Implementations")
		map("gri", telescope.lsp_implementations, "Implementations")
		map("<leader>D", telescope.lsp_type_definitions, "Type definitions")
		map("grt", telescope.lsp_type_definitions, "Type definitions")
		map("<leader>ds", telescope.lsp_document_symbols, "Document symbols")
		map("gO", telescope.lsp_document_symbols, "Document symbols")
		map("<leader>gs", telescope.lsp_dynamic_workspace_symbols, "Workspace symbols")
		map("gW", telescope.lsp_dynamic_workspace_symbols, "Workspace symbols")
		map("<leader>rn", vim.lsp.buf.rename, "Rename")
		map("<leader>ck", vim.lsp.buf.hover, "Hover documentation")
		map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
		map("<C-.>", vim.lsp.buf.code_action, "Code action", { "n", "x" })
		map("gD", vim.lsp.buf.declaration, "Declaration")

		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if client and client:supports_method("textDocument/inlayHint", buf) then
			map("<leader>th", function()
				local filter = { bufnr = buf }
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
			end, "Toggle inlay hints")
		end
		if client and client:supports_method("textDocument/documentHighlight", buf) then
			vim.api.nvim_clear_autocmds({ group = highlight, buffer = buf })
			vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
				group = highlight,
				buffer = buf,
				callback = vim.lsp.buf.document_highlight,
			})
			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
				group = highlight,
				buffer = buf,
				callback = vim.lsp.buf.clear_references,
			})
		end
	end,
})

vim.api.nvim_create_autocmd("LspDetach", {
	group = attach,
	callback = function(event)
		local buf = event.buf
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf, method = "textDocument/documentHighlight" })) do
			if client.id ~= event.data.client_id then
				return
			end
		end
		vim.api.nvim_clear_autocmds({ group = highlight, buffer = buf })
		vim.api.nvim_buf_call(buf, vim.lsp.buf.clear_references)
	end,
})
