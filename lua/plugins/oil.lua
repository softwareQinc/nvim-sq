---@type LazyPluginSpec
return {
   "stevearc/oil.nvim",
   dependencies = { "nvim-tree/nvim-web-devicons" }, -- optional
   -- Lazy loading is not recommended because it is very tricky to make it
   -- work correctly in all situations
   lazy = false,
   cmd = { "Oil" },
   ---@module 'oil'
   ---@type oil.SetupOpts
   opts = {
      default_file_explorer = false, -- retain native directory browser
      silence_scp_warning = true, -- disable scp warnings
      view_options = {
         show_hidden = true,
      },
      watch_for_changes = true, -- automatic refresh on external fs changes
   },
}
