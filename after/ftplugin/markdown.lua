-- 80/120 column markers
---@diagnostic disable-next-line: missing-fields
vim.wo[0][0].colorcolumn = { "80", "120" }

-- Split text at 80 columns
vim.bo.textwidth = 80

require("core.util").undo_ftplugin("setlocal colorcolumn< textwidth<")
