---@type LazyPluginSpec
return {
   "chomosuke/typst-preview.nvim",
   version = "1.*",
   ft = { "typst" },
   opts = {}, -- lazy.nvim implicitly calls `setup({})`
}
