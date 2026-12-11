-- Indentation
vim.opt_local.tabstop = 2

-- Concealment
vim.opt_local.conceallevel = 2

require("core.util").undo_ftplugin("setlocal tabstop< conceallevel<")
