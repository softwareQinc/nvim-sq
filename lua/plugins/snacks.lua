---@type LazyPluginSpec
return {
   "folke/snacks.nvim",
   priority = 1000,
   lazy = false,
   opts = {
      -- Customize the status column (gutter)
      statuscolumn = { enabled = true },
   },
}
