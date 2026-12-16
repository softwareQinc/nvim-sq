local util = require("core.util")
local keymaps = require("core.keymaps")

-- Keymaps to execute the current OpenQASM buffer in Normal mode via qpp_qasm
-- Requires qpp_qasm from Quantum++, https://github.com/softwareqinc/qpp
util.map_keys(keymaps.execute_current_qasm, { buffer = true })
