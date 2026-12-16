-- Keymaps to execute the current Python buffer in Normal mode
local util = require("core.util")
local keymaps = require("core.keymaps")

-- Keymaps to execute the current Python file in Normal mode
util.map_keys(keymaps.execute_current_python, { buffer = true })
