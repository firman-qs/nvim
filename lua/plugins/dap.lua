return {
	{
		"mfussenegger/nvim-dap",
		config = function()
			local dap = require("dap")
			local dap_utils = require("dap.utils")

			local function get_godot_pid()
				local attempts = 5
				local pid = nil
				for _ = 1, attempts do
					local output = vim.fn.system("pgrep -f 'godot4cs.*--remote-debug'")
					pid = tonumber(output)
					if pid then
						print("Found Godot PID: " .. pid)
						return pid
					end
					vim.wait(1000)
				end
				error("Godot process not found!")
			end

			dap.adapters.coreclr = {
				type = "executable",
				command = "/usr/bin/netcoredbg",
				args = { "--interpreter=vscode" },
			}

			dap.configurations.cs = {
				{
					type = "coreclr",
					name = "Debug Godot",
					request = "attach",
					processId = get_godot_pid,
					-- on_new_config = function(config)
					-- 	local godot_cmd = "/usr/local/bin/godot4cs --path "
					-- 		.. vim.fn.getcwd()
					-- 		.. " --remote-debug tcp://127.0.0.1:6007"
					-- 	vim.fn.jobstart(godot_cmd, {
					-- 		on_exit = function(_, code)
					-- 			if code ~= 0 then
					-- 				error("Failed to start Godot")
					-- 			end
					-- 		end,
					-- 	})
					-- end,
				},
			}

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

			-- Debugging keymaps
			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: Toggle breakpoint" })
			vim.keymap.set("n", "<leader>dc", dap.clear_breakpoints, { desc = "Debug: Clear Breakpoints" })
			vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Start/Continue" })
			vim.keymap.set("n", "<F6>", dap.step_over, { desc = "Debug: Step over" })
			vim.keymap.set("n", "<F7>", dap.step_into, { desc = "Debug: Step into" })
			vim.keymap.set("n", "<F8>", dap.step_out, { desc = "Debug: Step out" })
			vim.keymap.set("n", "<leader>dd", dap.disconnect, { desc = "Debug: disconnect" })
			vim.keymap.set("n", "<leader>dk", function()
				dap.terminate()
			end, { desc = "Debug: Terminate" })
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
