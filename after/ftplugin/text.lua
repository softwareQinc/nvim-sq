-- Split text at 80 columns
vim.opt_local.textwidth = 80

require("core.util").undo_ftplugin("setlocal textwidth<")
