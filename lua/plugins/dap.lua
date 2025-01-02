return {
	-- {
	-- 	"stevearc/overseer.nvim",
	-- 	config = function()
	-- 		require("overseer").setup()
	-- 	end,
	-- },
	{
		"mfussenegger/nvim-dap",
		config = function()
			local dap = require("dap")
			local dap_utils = require("dap.utils")

			-- require("dap.ext.vscode").load_launchjs()
			-- dap.adapters.coreclr = {
			-- 	type = "executable",
			-- 	command = "dotnet",
			-- 	args = { "build" },
			-- }
			-- dap.adapters.coreclr = {
			-- 	type = "executable",
			-- 	command = "netcoredbg",
			-- 	args = { "--interpreter=vscode" },
			-- }

			dap.adapters.coreclr = {
				type = "executable",
				command = "/usr/bin/netcoredbg",
				args = { "--interpreter=vscode" },
			}

			-- dap.adapters.coreclr = {
			-- 	type = "server",
			-- 	host = "127.0.0.1",
			-- 	port = 6006,
			-- 	executable = {
			-- 		command = "/usr/bin/netcoredbg",
			-- 		args = { "--interpreter=vscode" },
			-- 	},
			-- }
			-- dap.adapters.coreclr = {
			-- 	type = "server",
			-- 	host = "127.0.0.1",
			-- 	port = 6006,
			-- 	executable = {
			-- 		command = "/usr/bin/netcoredbg",
			-- 		args = { "--interpreter=vscode" },
			-- 	},
			-- }
			dap.configurations.cs = {
				{
					type = "coreclr",
					name = "Debug Godot",
					request = "attach",
					-- program = "/usr/local/bin/godot4cs",
					-- project = "${workspaceFolder}",
					-- launch_scene = true,
					processId = dap_utils.pick_process,
				},
			}
			-- dap.configurations.cs = {
			-- 	{
			-- 		type = "coreclr",
			-- 		name = "launch - netcoredbg",
			-- 		request = "launch",
			-- 		program = "/usr/local/bin/godot4cs",
			-- 		project = "${workspaceFolder}",
			-- 		launch_scene = true,
			-- 	},
			-- }

			dap.adapters.godot = {
				type = "server",
				host = "127.0.0.1",
				port = 6006,
			}

			dap.configurations.gdscript = {
				{
					type = "godot",
					request = "launch",
					name = "Launch scene",
					project = "${workspaceFolder}",
					launch_scene = true,
				},
			}

			-- dap.configurations.cs = {
			-- 	{
			-- 		type = "godot",
			-- 		request = "launch",
			-- 		name = "Launch scene",
			-- 		project = "${workspaceFolder}",
			-- 		launch_scene = true,
			-- 		-- type = "godot",
			-- 		-- name = "playyyy",
			-- 		-- request = "launch",
			-- 		-- -- program = "/usr/local/bin/godot4cs",
			-- 		-- project = "${workspaceFolder}",
			-- 		-- launch_scene = true,
			-- 	},
			-- }
			-- dap.configurations.cs = {
			-- 	{
			-- 		name = "launch - netcoredbg",
			-- 		type = "coreclr",
			-- 		request = "launch",
			-- 		preLaunchTask = "build",
			-- 		program = "/usr/local/bin/godot4cs",
			-- 		args = {},
			-- 		cwd = "${workspaceFolder}",
			-- 		stopAtEntry = false,
			-- 	},
			-- }

			-- Debugging keymaps
			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: Toggle breakpoint" })
			vim.keymap.set("n", "<leader><F5>", dap.continue, { desc = "Debug: Start/Continue" })
			vim.keymap.set("n", "<leader><F7>", dap.step_over, { desc = "Debug: Step over" })
			vim.keymap.set("n", "<leader><F8>", dap.step_into, { desc = "Debug: Step into" })
			vim.keymap.set("n", "<leader><F9>", dap.step_out, { desc = "Debug: Step out" })
			vim.keymap.set("n", "<leader><F6>", function()
				dap.terminate()
			end, { desc = "Debug: Terminate" })
		end,
	},
	{
		"nicholasmata/nvim-dap-cs",
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			-- require("dap-cs").setup()
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
		},
		config = function()
			local dap, dapui = require("dap"), require("dapui")
			dapui.setup({})
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
		end,
	},
}
