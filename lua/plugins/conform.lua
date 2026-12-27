---@type LazyPluginSpec
return {
   "stevearc/conform.nvim",
   event = { "BufReadPost", "BufNewFile" },
   config = function()
      local state = require("core.state")
      require("conform").setup({
         formatters_by_ft = {
            cmake = { "cmake_format" },
            go = { "golines", "gofumpt", "goimports" },
            javascript = { "prettier" },
            json = { "prettier" },
            lua = { "stylua" },
            markdown = { "prettier" },
            python = { "black" },
            sh = { "shfmt" },
            typescript = { "prettier" },
         },
         default_format_opts = {
            lsp_format = "fallback",
         },
         ---@param bufnr integer Buffer number
         ---@return conform.FormatOpts|nil
         format_on_save = function(bufnr)
            -- Buffer-local override (true/false) has highest priority
            -- nil -> inherit global setting
            local enabled = vim.b[bufnr].format_on_save_current_buffer

            -- No buffer override -> use global toggle
            if enabled == nil then
               enabled = state.format_on_save_enabled_at_startup
            end

            -- If formatting is disabled (buffer or global), skip
            if not enabled then
               return
            end

            return { timeout_ms = 500 }
         end,
      })
   end,
}
