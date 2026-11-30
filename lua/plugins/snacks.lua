---@type LazyPluginSpec
return {
   "folke/snacks.nvim",
   priority = 1000,
   lazy = false,
   opts = {
      -- Customize the status column (gutter)
      statuscolumn = {
         enabled = true,
         left = { "sign" }, -- Diagnostic and other signs on the left
         right = { "git" }, -- Git change indicators on the right
      },
      -- Delete buffers without disrupting the window layout
      bufdelete = { enabled = true },
   },
}
