-- Disable absolute and relative line numbers in the native directory browser
vim.wo[0][0].number = false
vim.wo[0][0].relativenumber = false

require("core.util").undo_ftplugin("setlocal number< relativenumber<")
