-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
   local lazyrepo = "https://github.com/folke/lazy.nvim.git"
   local out = vim.fn.system({
      "git",
      "clone",
      "--filter=blob:none",
      "--branch=stable",
      lazyrepo,
      lazypath,
   })
   if vim.v.shell_error ~= 0 then
      vim.api.nvim_echo({
         { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
         { out, "WarningMsg" },
         { "\nPress any key to exit..." },
      }, true, {})
      vim.fn.getchar()
      os.exit(1)
   end
end
-- TODO: Eventually migrate to `vim.o`
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
   spec = {
      -- Import your plugins
      { import = "plugins" },
   },
   -- Configure any other settings here. See the documentation for more details.
   -- Color scheme that will be used when installing plugins
   install = { colorscheme = { "habamax" } },
   -- Check for plugin updates
   checker = {
      enabled = false, -- automatically check for plugin updates
      notify = false, -- get a notification when new updates are found
   },
   -- UI settings
   ui = {
      border = "rounded",
   },
   -- Use the native directory browser on Neovim 0.13+
   performance = {
      rtp = {
         disabled_plugins = vim.fn.has("nvim-0.13") == 1 and { "netrwPlugin" }
            or {},
      },
   },
})
