local util = require("core.util")
local keymaps = require("core.keymaps")

-- 80/120 column markers
---@diagnostic disable-next-line: missing-fields
vim.wo[0][0].colorcolumn = { "80", "120" }
util.undo_ftplugin("setlocal colorcolumn<")

-- Keymaps to execute the current C++ buffer in Normal mode
util.map_keys(keymaps.compile_and_execute_current_cpp, { buffer = true })
