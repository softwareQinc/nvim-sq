-- Indentation, matching `.stylua.toml` settings
vim.bo.tabstop = 3

require("core.util").undo_ftplugin("setlocal tabstop<")
