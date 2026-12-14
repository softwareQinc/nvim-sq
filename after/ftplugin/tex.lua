-- Split text at 80 columns
vim.bo.textwidth = 80

require("core.util").undo_ftplugin("setlocal textwidth<")
