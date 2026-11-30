-- Use Neovim's paragraph wrapping for gq in Typst buffers.
vim.opt_local.textwidth = 80
vim.opt_local.formatexpr = ""
vim.b.undo_ftplugin = (vim.b.undo_ftplugin and vim.b.undo_ftplugin .. " | " or "") .. "setlocal textwidth< formatexpr<"
