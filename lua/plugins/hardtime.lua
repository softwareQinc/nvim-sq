---@type LazyPluginSpec
return {
   -- NOTE: If enabled, you may want to set `showmode = false` in
   -- `lua/core/options.lua` so the status mode does not overwrite Hardtime
   -- messages while in Insert mode
   "m4xshen/hardtime.nvim",
   dependencies = { "MunifTanjim/nui.nvim" },
   lazy = false,
   opts = function()
      local state = require("core.state")
      return {
         enabled = state.hardtime_enabled_at_startup,
         restricted_keys = {
            -- Allow j/k without hardtime restrictions
            ["j"] = false,
            ["k"] = false,
         },
         disable_mouse = false,
      }
   end,
}
