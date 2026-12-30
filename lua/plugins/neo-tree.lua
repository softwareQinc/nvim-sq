---@type LazyPluginSpec
return {
   "nvim-neo-tree/neo-tree.nvim",
   dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional
   },
   cmd = "Neotree",
   branch = "v3.x",
   opts = {
      filesystem = {
         hijack_netrw_behavior = "disabled", -- retain native directory browser
         use_libuv_file_watcher = true, -- automatic refresh on external fs changesa
      },
   },
}
