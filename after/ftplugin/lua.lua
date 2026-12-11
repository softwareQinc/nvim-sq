-- Indentation, matching `.stylua.toml` settings
vim.opt_local.tabstop = 3

require("core.util").undo_ftplugin("setlocal tabstop<")
