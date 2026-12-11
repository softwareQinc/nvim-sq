-- 80/120 column markers
---@diagnostic disable-next-line: missing-fields
vim.opt_local.colorcolumn = { "80", "120" }

-- Split text at 80 columns
vim.opt_local.textwidth = 80

require("core.util").undo_ftplugin("setlocal colorcolumn< textwidth<")
