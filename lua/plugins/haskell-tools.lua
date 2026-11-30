---@type LazyPluginSpec
return {
   -- Haskell tooling support
   "mrcjkb/haskell-tools.nvim",
   version = "*",
   ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
   config = function()
      require("telescope").load_extension("ht")
      local grp = vim.api.nvim_create_augroup("Haskell-tools", { clear = true })
      vim.api.nvim_create_autocmd("LspAttach", {
         group = grp,
         desc = "Keymaps haskell-tools (buffer-local)",
         callback =
            ---@param ev vim.api.keyset.create_autocmd.callback_args
            function(ev)
               local client = vim.lsp.get_client_by_id(ev.data.client_id)
               if not client or client.name ~= "hls" then
                  return
               end
               -- Buffer-local keymaps
               local keymaps = require("core.keymaps")
               local util = require("core.util")
               util.map_keys(keymaps.haskell_tools, { buffer = ev.buf })
            end,
      })
   end,
}
