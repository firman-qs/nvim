return {
	rust_analyzer = {},
	svelte = {},
	html = {},
	cssls = {},
	eslint = {},
	julials = {
		-- Mason's bundled SymbolServer crashes on Julia 1.13. Install the 1.12 channel with `juliaup add 1.12`.
		cmd_env = { JULIAUP_CHANNEL = "1.12" },
	},
	tailwindcss = {},
	tinymist = {
		on_attach = function(client, bufnr)
			client.server_capabilities.documentFormattingProvider = false
			client.server_capabilities.documentRangeFormattingProvider = false

			vim.bo[bufnr].formatexpr = ""
		end,
	},

	lua_ls = {
		on_init = function(client)
			client.server_capabilities.documentFormattingProvider = false

			if client.workspace_folders then
				local path = client.workspace_folders[1].name
				if
					path ~= vim.fn.stdpath("config")
					and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
				then
					return
				end
			end

			client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
				runtime = {
					version = "LuaJIT",
					path = { "lua/?.lua", "lua/?/init.lua" },
				},
				workspace = {
					checkThirdParty = false,
					library = vim.tbl_extend("force", vim.api.nvim_get_runtime_file("", true), {
						"${3rd}/luv/library",
						"${3rd}/busted/library",
					}),
				},
			})
		end,
		settings = {
			Lua = {
				format = { enable = false },
			},
		},
	},
}
