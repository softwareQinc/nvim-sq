---@type LazySpec
return {
   -- Tree-sitter: syntax parsing, highlighting, indentation, and folding
   {
      "nvim-treesitter/nvim-treesitter",
      branch = "main",
      build = ":TSUpdate",
      lazy = false,
      config = function()
         local ts = require("nvim-treesitter")
         local util = require("core.util")
         local parsers = {
            "c",
            "lua",
            "luadoc",
            "query",
            "vim",
            "vimdoc",
         }

         -- Install missing parsers asynchronously
         ts.install(parsers)

         local available_parsers =
            require("nvim-treesitter.config").get_available()

         -- Disable Tree-sitter highlighting for selected languages
         local disabled_ts_highlight = {
            latex = true, -- conflicts with VimTeX
         }

         -- Track pending parser installation timers by buffer
         local timers = {}

         -- Track buffers with Tree-sitter features enabled
         local enabled_buffers = {}

         --- Check whether a Tree-sitter parser is available
         ---@param lang string Tree-sitter language
         ---@return boolean
         local function parser_is_available(lang)
            return vim.tbl_contains(available_parsers, lang)
         end

         --- Check whether a Tree-sitter parser is installed and loadable
         ---@param lang string Tree-sitter language
         ---@return boolean
         local function parser_is_installed(lang)
            return vim.treesitter.language.add(lang) == true
         end

         --- Stop and remove a pending parser installation timer
         ---@param buf integer Buffer handle
         local function stop_timer(buf)
            local timer = timers[buf]
            timers[buf] = nil

            if timer and not timer:is_closing() then
               timer:stop()
               timer:close()
            end
         end

         --- Enable Tree-sitter folding in windows displaying a buffer
         ---@param buf integer Buffer handle
         local function enable_treesitter_folding(buf)
            for _, win in ipairs(vim.fn.win_findbuf(buf)) do
               vim.wo[win][0].foldmethod = "expr"
               vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            end
         end

         --- Enable Tree-sitter-based features for a buffer
         ---@param buf integer Buffer handle
         ---@param language string Tree-sitter language
         local function enable_treesitter_features(buf, language)
            -- Guard against deleted or unloaded buffers
            if
               not vim.api.nvim_buf_is_valid(buf)
               or not vim.api.nvim_buf_is_loaded(buf)
            then
               return
            end

            -- Folding
            enable_treesitter_folding(buf)

            -- Highlighting: skip special buffers and excluded languages
            if
               vim.bo[buf].buftype == ""
               and not disabled_ts_highlight[language]
            then
               vim.treesitter.start(buf, language)
            end

            -- Indentation
            vim.bo[buf].indentexpr =
               "v:lua.require'nvim-treesitter'.indentexpr()"

            -- Register local option cleanup
            vim.api.nvim_buf_call(buf, function()
               util.undo_ftplugin("setlocal foldmethod< foldexpr< indentexpr<")
            end)

            enabled_buffers[buf] = true
         end

         local grp =
            vim.api.nvim_create_augroup("treesitter.setup", { clear = true })

         vim.api.nvim_create_autocmd("FileType", {
            group = grp,
            callback =
               ---@param args vim.api.keyset.create_autocmd.callback_args
               function(args)
                  local buf = args.buf
                  local filetype = args.match
                  local language = vim.treesitter.language.get_lang(filetype)
                     or filetype

                  -- Cancel any pending installation check for this buffer
                  stop_timer(buf)
                  enabled_buffers[buf] = nil

                  -- Enable features immediately if the parser is installed
                  if parser_is_installed(language) then
                     enable_treesitter_features(buf, language)
                     return
                  end

                  -- Skip unsupported languages
                  if not parser_is_available(language) then
                     return
                  end

                  -- Install the missing parser asynchronously
                  ts.install(language)

                  local timer = assert(vim.uv.new_timer())
                  timers[buf] = timer

                  timer:start(
                     500,
                     500,
                     vim.schedule_wrap(function()
                        -- Ignore cancelled or superseded timers
                        if timers[buf] ~= timer or timer:is_closing() then
                           return
                        end

                        -- Stop if the buffer is no longer valid or its
                        -- filetype has changed
                        if
                           not vim.api.nvim_buf_is_valid(buf)
                           or not vim.api.nvim_buf_is_loaded(buf)
                           or vim.bo[buf].filetype ~= filetype
                        then
                           stop_timer(buf)
                           return
                        end

                        if parser_is_installed(language) then
                           stop_timer(buf)
                           enable_treesitter_features(buf, language)
                        end
                     end)
                  )

                  -- Safety timeout: stop checking after 60 seconds
                  vim.defer_fn(function()
                     if timers[buf] == timer then
                        stop_timer(buf)
                     end
                  end, 60000)
               end,
         })

         -- Enable folding when an existing buffer is displayed in a window
         vim.api.nvim_create_autocmd("BufWinEnter", {
            group = grp,
            callback = function(args)
               if enabled_buffers[args.buf] then
                  enable_treesitter_folding(args.buf)
               end
            end,
         })

         -- Clean up timers and buffer state when unloading buffers
         vim.api.nvim_create_autocmd("BufUnload", {
            group = grp,
            callback = function(args)
               stop_timer(args.buf)
               enabled_buffers[args.buf] = nil
            end,
         })
      end,
   },

   -- Tree-sitter: Current code context
   {
      "nvim-treesitter/nvim-treesitter-context",
      dependencies = { "nvim-treesitter/nvim-treesitter" },
      event = "BufReadPost",
   },

   -- Tree-sitter: Text objects
   {
      "nvim-treesitter/nvim-treesitter-textobjects",
      dependencies = { "nvim-treesitter/nvim-treesitter" },
      branch = "main",
      keys = require("core.keymaps").nvim_treesitter_textobjects,
      config = function()
         require("nvim-treesitter-textobjects").setup({
            -- Define your own text objects mappings similar to ip (inner
            -- paragraph) and ap (a paragraph)
            select = {
               -- Automatically jump forward to textobj, similar to
               -- `targets.vim`
               lookahead = true,
               -- You can choose the select mode (default is charwise 'v')
               --
               -- Can also be a function which gets passed a table with the keys
               -- * query_string: e.g., '@function.inner'
               -- * method: e.g., 'v' or 'o'
               -- and should return the mode ('v', 'V', or '<c-v>') or a table
               -- mapping query_strings to modes
               selection_modes = {
                  ["@parameter.outer"] = "v", -- charwise
                  ["@function.outer"] = "V", -- linewise
                  -- ['@class.outer'] = '<c-v>', -- blockwise
               },
               -- If you set this to `true` (default is `false`) then any
               -- textobject is extended to include preceding or succeeding
               -- whitespace. Succeeding whitespace has priority in order to
               -- act similarly to eg the built-in `ap`.
               --
               -- Can also be a function which gets passed a table with the keys
               -- * query_string: e.g., '@function.inner'
               -- * selection_mode: e.g., 'v'
               -- and should return true of false
               include_surrounding_whitespace = false,
            },

            -- Define your own mappings to jump to the next or previous text
            -- object. This is similar to ]m, [m, ]M, [M Neovim's mappings to
            -- jump to the next or previous function
            move = {
               -- Whether to set jumps in the jumplist
               set_jumps = true,
            },
         })
      end,
   },
}
