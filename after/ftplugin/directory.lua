-- Disable absolute and relative line numbers in the native directory browser
vim.opt_local.number = false
vim.opt_local.relativenumber = false

require("core.util").undo_ftplugin("setlocal number< relativenumber<")
