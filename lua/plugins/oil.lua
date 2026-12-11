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
      silence_scp_warning = true, -- disable scp warnings
      default_file_explorer = false, -- retain native directory browser
      view_options = {
         show_hidden = true,
      },
   },
}
