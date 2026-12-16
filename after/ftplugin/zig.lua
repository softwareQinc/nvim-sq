local util = require("core.util")
local keymaps = require("core.keymaps")

-- Keymaps to execute the current Zig buffer in Normal mode
util.map_keys(keymaps.compile_and_execute_current_zig, { buffer = true })
