---@type LazyPluginSpec
return {
   "nvim-neorg/neorg",
   ft = { "norg" },
   opts = {
      load = {
         ["core.defaults"] = {},
         ["core.concealer"] = {},
         ["core.dirman"] = {
            config = {
               workspaces = {
                  notes = require("core.util").resolve_path("~/notes/neorg"),
               },
               default_workspace = "notes",
            },
         },
      },
   },
}
