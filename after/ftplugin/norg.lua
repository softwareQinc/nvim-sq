-- Indentation
vim.bo.tabstop = 2

-- Concealment
vim.wo[0][0].conceallevel = 2

require("core.util").undo_ftplugin("setlocal tabstop< conceallevel<")
