local util = require("core.util")
local keymaps = require("core.keymaps")

-- Indentation, matching `.stylua.toml` settings
vim.bo.tabstop = 3
util.undo_ftplugin("setlocal tabstop<")

-- Keymaps to execute the current Lua buffer/visual selection in
-- Normal/Visual mode
util.map_keys(keymaps.execute_current_lua, { buffer = true })
