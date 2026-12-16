-- Keymaps

---@class CoreKeymaps
local M = {}

------------------------------------------------------------------------------
-- Global keymaps
M.generic = {
   n = {
      ["<leader>|"] = {
         "<cmd> vsplit <CR>",
         { desc = "Split vertically [|]" },
      },
      ["<leader>-"] = {
         "<cmd> split <CR>",
         { desc = "Split horizontally [-]" },
      },
      ["<leader>q"] = {
         function()
            local util = require("core.util")
            util.smart_bd()
         end,
         { desc = "[Q]uit/close current buffer" },
      },

      ["<ESC>"] = { "<cmd> nohlsearch <CR>" },

      ["<leader>bl"] = {
         function()
            vim.o.background = "light"
         end,
         { desc = "[B]ackground [l]ight" },
      },
      ["<leader>bd"] = {
         function()
            vim.o.background = "dark"
         end,
         { desc = "[B]ackground [d]ark" },
      },
      ["<leader>bt"] = {
         function()
            ---@diagnostic disable-next-line: undefined-field
            vim.o.background = vim.o.background == "light" and "dark" or "light"
         end,
         { desc = "[B]ackground [t]oggle, light <-> dark toggle" },
      },

      ["<M-h>"] = { "<C-w>5<", { desc = "Resize split right" } },
      ["<M-l>"] = { "<C-w>5>", { desc = "Resize split left" } },
      ["<M-k>"] = { "<C-w>5-", { desc = "Resize split up" } },
      ["<M-j>"] = { "<C-w>5+", { desc = "Resize split down" } },

      ["<leader>p"] = {
         '"+p',
         { desc = "[P]aste from system clipboard" },
      },
      ["<leader>y"] = {
         '"+y',
         { desc = "[Y]ank to system clipboard" },
      },
      ["<leader>_"] = {
         '"_d',
         { desc = "Delete without yanking (black hole)" },
      },
   },
   x = {
      ["<leader>p"] = {
         '"+p',
         { desc = "[P]aste over selection from system clipboard" },
      },
      ["<leader>y"] = {
         '"+y',
         { desc = "[Y]ank selection to system clipboard" },
      },
      ["<leader>_"] = {
         '"_d',
         { desc = "Delete selection without yanking (black hole)" },
      },
      ["p"] = {
         '"_dP',
         { desc = "Paste without overwriting register" },
      },
      ["<"] = {
         "<gv",
         { desc = "Indent left (keep selection)" },
      },
      [">"] = {
         ">gv",
         { desc = "Indent right (keep selection)" },
      },
   },
   t = {
      ["<Esc><Esc>"] = {
         "<C-\\><C-n>",
         { desc = "Exit Terminal mode and return to Normal mode" },
      },
   },
   -- [{ "n", "i", "v", "x" }] = {
   --    ["<Up>"] = { "<Nop>" },
   --    ["<Down>"] = { "<Nop>" },
   --    ["<Left>"] = { "<Nop>" },
   --    ["<Right>"] = { "<Nop>" },
   -- },
}

M.blink = {
   n = {
      ["<leader>bc"] = {
         function()
            vim.b.completion = not (vim.b.completion ~= false)
            vim.notify(
               ("Blink completion (current buffer): %s"):format(
                  vim.b.completion
               ),
               vim.log.levels.INFO,
               { title = "core.keymaps.blink" }
            )
         end,
         { desc = "[B]link [c]ompletion (current buffer) toggle" },
      },
   },
}

M.carbon_now = {
   n = {
      ["<leader>cn"] = {
         ":CarbonNow <CR>",
         { desc = "[C]arbon[N]ow screenshot" },
      },
   },
   x = {
      ["<leader>cn"] = {
         ":CarbonNow <CR>",
         { desc = "[C]arbon[N]ow screenshot (visual selection) " },
      },
   },
}

M.color_toggle = {
   n = {
      ["<leader>tl"] = {
         function()
            local ui = require("core.ui")
            local state = require("core.state")
            state.color_toggle_current.manual_set = true
            ui.set_light_scheme(state.color_toggle_current["light"])
         end,
         { desc = "[T]heme [l]ight" },
      },
      ["<leader>td"] = {
         function()
            local ui = require("core.ui")
            local state = require("core.state")
            state.color_toggle_current.manual_set = true
            ui.set_dark_scheme(state.color_toggle_current["dark"])
         end,
         { desc = "[T]heme [d]ark" },
      },
      ["<leader>tt"] = {
         function()
            local ui = require("core.ui")
            local current = require("core.state").color_toggle_current
            current.manual_set = true
            if current.light_scheme_set then
               ui.set_dark_scheme(current.dark)
            else
               ui.set_light_scheme(current.light)
            end
         end,
         { desc = "[T]heme [t]oggle, light <-> dark toggle" },
      },
   },
}

M.conform = {
   n = {
      ["<leader>fos"] = {
         function()
            local state = require("core.state")
            state.format_on_save_enabled_at_startup =
               not state.format_on_save_enabled_at_startup
            vim.notify(
               ("Conform/LSP format on save (global): %s"):format(
                  state.format_on_save_enabled_at_startup
               ),
               vim.log.levels.INFO,
               { title = "core.keymaps.conform" }
            )
         end,
         { desc = "Conform/LSP [fo]rmat on [s]ave (global) toggle" },
      },
      ["<leader>foS"] = {
         function()
            local state = require("core.state")
            if vim.b.format_on_save_current_buffer == nil then
               vim.b.format_on_save_current_buffer =
                  state.format_on_save_enabled_at_startup
            end
            vim.b.format_on_save_current_buffer =
               not vim.b.format_on_save_current_buffer
            vim.notify(
               ("Conform/LSP format on save (current buffer): %s"):format(
                  vim.b.format_on_save_current_buffer
               ),
               vim.log.levels.INFO,
               { title = "core.keymaps.conform" }
            )
         end,
         { desc = "Conform/LSP [fo]rmat on [S]ave (current buffer) toggle" },
      },
   },
   [{ "n", "x" }] = {
      ["<leader>fm"] = {
         function()
            require("conform").format({ lsp_fallback = true, async = false })
         end,
         { desc = "Conform/LSP [f]or[m]at" },
      },
   },
}

M.dashboard = {
   n = {
      ["<leader>a"] = {
         function()
            require("dashboard")
            vim.cmd.Dashboard()
         end,
         { desc = "D[a]shboard" },
      },
   },
}

M.hardtime = {
   n = {
      ["<leader>hd"] = {
         function()
            vim.cmd.Hardtime("disable")
            local state = require("core.state")
            state.hardtime_enabled_at_startup = false
            vim.notify(
               ("Hardtime: %s"):format(state.hardtime_enabled_at_startup),
               vim.log.levels.INFO,
               { title = "core.keymaps.hardtime" }
            )
         end,
         { desc = "[H]ardtime [d]isable" },
      },
      ["<leader>he"] = {
         function()
            vim.cmd.Hardtime("enable")
            local state = require("core.state")
            state.hardtime_enabled_at_startup = true
            vim.notify(
               ("Hardtime: %s"):format(state.hardtime_enabled_at_startup),
               vim.log.levels.INFO,
               { title = "core.keymaps.hardtime" }
            )
         end,
         { desc = "[H]ardtime [e]nable" },
      },
      ["<leader>hr"] = {
         function()
            vim.cmd.Hardtime("report")
         end,
         { desc = "[H]ardtime [r]eport" },
      },
      ["<leader>ht"] = {
         function()
            vim.cmd.Hardtime("toggle")
            local state = require("core.state")
            state.hardtime_enabled_at_startup =
               not state.hardtime_enabled_at_startup
            vim.notify(
               ("Hardtime: %s"):format(state.hardtime_enabled_at_startup),
               vim.log.levels.INFO,
               { title = "core.keymaps.hardtime" }
            )
         end,
         { desc = "[H]ardtime [t]oggle (toggle)" },
      },
   },
}

M.harpoon = {
   n = {
      ["<leader>jj"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():add()
         end,
         { desc = "Harpoon add mark" },
      },
      ["<leader>jh"] = {
         function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
         end,
         { desc = "Harpoon quick menu" },
      },
      ["<leader>jp"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():prev()
         end,
         { desc = "Harpoon [p]revious" },
      },
      ["<leader>jn"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():next()
         end,
         { desc = "Harpoon [n]ext" },
      },
      ["<leader>j1"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():select(1)
         end,
         { desc = "Harpoon [1]" },
      },
      ["<leader>j2"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():select(2)
         end,
         { desc = "Harpoon [2]" },
      },
      ["<leader>j3"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():select(3)
         end,
         { desc = "Harpoon [3]" },
      },
      ["<leader>j4"] = {
         function()
            local harpoon = require("harpoon")
            harpoon:list():select(4)
         end,
         { desc = "Harpoon [4]" },
      },
      ["<leader>fj"] = {
         function()
            local harpoon = require("harpoon")
            local list = harpoon:list()
            local items = {}
            for index, item in ipairs(list.items) do
               local value = item.value or item.context and item.context.value
               if value and value ~= "" then
                  table.insert(items, ("%d: %s"):format(index, value))
               end
            end
            require("fzf-lua").fzf_exec(items, {
               prompt = "Harpoon> ",
               actions = {
                  ["default"] = function(selected)
                     if not selected[1] then
                        return
                     end
                     local index = tonumber(selected[1]:match("^(%d+):"))
                     if index then
                        list:select(index)
                     end
                  end,
               },
            })
         end,
         { desc = "FzfLua Harpoon marks" },
      },
   },
}

M.lazy_git = {
   n = {
      ["<leader>lg"] = { "<cmd> LazyGit <CR>", { desc = "[L]azy[G]it (git)" } },
   },
}

M.neo_tree = {
   n = {
      ["<leader>n"] = {
         "<cmd> Neotree toggle <CR>",
         { desc = "[N]eo-tree toggle" },
      },
   },
}

M.directory = {
   n = {
      ["<leader>e"] = {
         function()
            if vim.fn.has("nvim-0.13") == 0 then
               vim.cmd("Lexplore 25")
               return
            end

            local wins = vim.api.nvim_tabpage_list_wins(0)
            for _, win in ipairs(wins) do
               local buf = vim.api.nvim_win_get_buf(win)
               if vim.bo[buf].filetype == "directory" then
                  if #wins > 1 then
                     vim.api.nvim_win_close(win, false)
                  end
                  return
               end
            end

            local dir = vim.fn.expand("%:p:h")
            if vim.fn.isdirectory(dir) == 0 then
               dir = vim.fn.getcwd()
            end

            local width = math.floor(vim.o.columns * 0.25)
            vim.cmd("topleft " .. width .. "vsplit " .. vim.fn.fnameescape(dir))
            vim.wo.winfixwidth = true
         end,
         { desc = "Directory [e]xplorer toggle" },
      },
   },
}

M.nvim_treesitter_context = {
   n = {
      ["<leader>tc"] = {
         function()
            local tsc = require("treesitter-context")
            tsc.toggle()
            vim.notify(
               ("Tree-sitter context: %s"):format(
                  tsc.enabled() and "true" or "false"
               ),
               vim.log.levels.INFO,
               { title = "core.keymaps.nvim_treesitter_context" }
            )
         end,
         { desc = "[T]ree-sitter [c]ontext toggle" },
      },
      ["[^"] = {
         function()
            local tsc = require("treesitter-context")
            tsc.go_to_context(vim.v.count1)
         end,
         {
            desc = "Tree-sitter jump to parent context (repeatable with count)",
         },
      },
   },
}

M.nvim_treesitter_textobjects = {
   -- Swap keymaps
   n = {
      ["<leader>>"] = {
         function()
            require("nvim-treesitter-textobjects.swap").swap_next(
               "@parameter.inner"
            )
         end,
         { desc = "Swap with next parameter (TS)" },
      },
      ["<leader><"] = {
         function()
            require("nvim-treesitter-textobjects.swap").swap_previous(
               "@parameter.inner"
            )
         end,
         { desc = "Swap with previous parameter (TS)" },
      },
   },

   -- Select keymaps
   [{ "x", "o" }] = {
      ["am"] = {
         function()
            require("nvim-treesitter-textobjects.select").select_textobject(
               "@function.outer",
               "textobjects"
            )
         end,
         { desc = "Select outer [m]ethod/function (TS)" },
      },
      ["im"] = {
         function()
            require("nvim-treesitter-textobjects.select").select_textobject(
               "@function.inner",
               "textobjects"
            )
         end,
         { desc = "Select inner [m]ethod/function (TS)" },
      },
      ["ac"] = {
         function()
            require("nvim-treesitter-textobjects.select").select_textobject(
               "@class.outer",
               "textobjects"
            )
         end,
         { desc = "Select outer [c]lass (TS)" },
      },
      ["ic"] = {
         function()
            require("nvim-treesitter-textobjects.select").select_textobject(
               "@class.inner",
               "textobjects"
            )
         end,
         { desc = "Select inner [c]lass (TS)" },
      },
      ["ao"] = {
         function()
            require("nvim-treesitter-textobjects.select").select_textobject(
               "@local.scope",
               "locals"
            )
         end,
         { desc = "Select local sc[o]pe (TS)" },
      },
   },

   -- Move keymaps
   [{ "n", "x", "o" }] = {
      ["]m"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next_start(
               "@function.outer",
               "textobjects"
            )
         end,
         { desc = "Next [m]ethod/function start (TS)" },
      },
      ["]M"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next_end(
               "@function.outer",
               "textobjects"
            )
         end,
         { desc = "Next [M]ethod/function end (TS)" },
      },
      ["[m"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous_start(
               "@function.outer",
               "textobjects"
            )
         end,
         { desc = "Previous [m]ethod/function start (TS)" },
      },
      ["[M"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous_end(
               "@function.outer",
               "textobjects"
            )
         end,
         { desc = "Previous [M]ethod/function end (TS)" },
      },
      ["]]"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next_start(
               "@class.outer",
               "textobjects"
            )
         end,
         { desc = "Next class start (TS)" },
      },
      ["]["] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next_end(
               "@class.outer",
               "textobjects"
            )
         end,
         { desc = "Next class end (TS)" },
      },
      ["[["] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous_start(
               "@class.outer",
               "textobjects"
            )
         end,
         { desc = "Previous class start (TS)" },
      },
      ["[]"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous_end(
               "@class.outer",
               "textobjects"
            )
         end,
         { desc = "Previous class end (TS)" },
      },
      ["]f"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next(
               "@conditional.outer",
               "textobjects"
            )
         end,
         { desc = "Next i[f]/conditional (TS)" },
      },
      ["[f"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous(
               "@conditional.outer",
               "textobjects"
            )
         end,
         { desc = "Previous i[f]/conditional (TS)" },
      },
      ["]o"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next_start(
               "@local.scope",
               "locals"
            )
         end,
         { desc = "Next local sc[o]pe start (TS)" },
      },
      ["[o"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous_start(
               "@local.scope",
               "locals"
            )
         end,
         { desc = "Previous local sc[o]pe start (TS)" },
      },
      ["]r"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_next_start(
               { "@loop.inner", "@loop.outer" },
               "textobjects"
            )
         end,
         { desc = "Next [r]epeat/loop start (TS)" },
      },
      ["[r"] = {
         function()
            require("nvim-treesitter-textobjects.move").goto_previous_start(
               { "@loop.inner", "@loop.outer" },
               "textobjects"
            )
         end,
         { desc = "Previous [r]epeat/loop start (TS)" },
      },
   },
}

M.oil = {
   n = {
      ["<leader>."] = { "<cmd> Oil <CR>", { desc = "Oil [.]" } },
   },
}

M.spectre = {
   n = {
      ["<leader>S"] = {
         "<cmd> lua require('spectre').toggle() <CR>",
         { desc = "[S]pectre toggle" },
      },
      ["<leader>sw"] = {
         "<cmd> lua require('spectre').open_visual({select_word=true}) <CR>",
         { desc = "[S]pectre search current [w]ord" },
      },
      ["<leader>sf"] = {
         "<cmd> lua require('spectre').open_file_search({select_word=true}) <CR>",
         { desc = "[S]pectre search current [f]ile" },
      },
      ["<leader>sq"] = {
         "<cmd> lua require('spectre.actions').send_to_qf() <CR>",
         { desc = "[S]pectre send all items to [q]uickfix list" },
      },
   },
   x = {
      ["<leader>sw"] = {
         "<esc><cmd> lua require('spectre').open_visual() <CR>",
         { desc = "[S]pectre search current [w]ord" },
      },
   },
}

M.fzflua = {
   n = {
      ["<leader>co"] = {
         "<cmd> FzfLua colorschemes <CR>",
         { desc = "FzfLua [co]lorscheme" },
      },
      ["<leader>fa"] = {
         "<cmd> FzfLua files follow=true no_ignore=true hidden=true <CR>",
         { desc = "FzfLua [a]ll files" },
      },
      ["<leader>fb"] = {
         "<cmd> FzfLua buffers <CR>",
         { desc = "FzfLua [b]uffers" },
      },
      ["<leader>fc"] = {
         "<cmd> FzfLua git_commits <CR>",
         { desc = "FzfLua Git [c]ommits" },
      },
      ["<leader>fC"] = {
         "<cmd> FzfLua git_bcommits <CR>",
         { desc = "FzfLua Git buffer [C]ommits" },
      },
      ["<leader>fe"] = {
         "<cmd> FzfLua oldfiles <CR>",
         { desc = "FzfLua r[e]cent files" },
      },
      ["<leader>ff"] = {
         "<cmd> FzfLua files <CR>",
         { desc = "FzfLua [f]iles" },
      },
      ["<leader>fg"] = {
         "<cmd> FzfLua live_grep <CR>",
         { desc = "FzfLua live [g]rep" },
      },
      ["<leader>fG"] = {
         function()
            local search_paths = require("core.util").get_buffer_paths()
            if #search_paths == 0 then
               vim.notify(
                  "No open file buffers found to live grep",
                  vim.log.levels.WARN
               )
               return
            end
            require("fzf-lua").live_grep({
               search_paths = search_paths,
            })
         end,
         { desc = "FzfLua live [G]rep open buffers" },
      },
      ["<leader>fh"] = {
         "<cmd> FzfLua helptags <CR>",
         { desc = "FzfLua [h]elp tags" },
      },
      ["<leader>fi"] = {
         "<cmd> FzfLua git_files <CR>",
         { desc = "FzfLua G[i]t files" },
      },
      ["<leader>fn"] = {
         "<cmd> lua require('fzf-lua').files({ cwd = vim.fn.stdpath('config') }) <CR>",
         { desc = "FzfLua [n]vim config files" },
      },
      ["<leader>fs"] = {
         "<cmd> FzfLua git_status <CR>",
         { desc = "FzfLua Git [s]tatus" },
      },
      ["<leader>fS"] = {
         "<cmd> FzfLua grep_cword <CR>",
         { desc = "FzfLua grep [S]tring" },
      },
      ["<leader>fT"] = {
         function()
            local search_paths = require("core.util").get_buffer_paths()
            if #search_paths == 0 then
               vim.notify(
                  "No open file buffers found to grep",
                  vim.log.levels.WARN
               )
               return
            end
            require("fzf-lua").grep_cword({
               search_paths = search_paths,
            })
         end,
         { desc = "FzfLua grep s[T]ring open buffers" },
      },
      ["<leader>fz"] = {
         "<cmd> FzfLua blines <CR>",
         { desc = "FzfLua fu[z]zy find current buffer" },
      },
      ["<leader>f'"] = {
         "<cmd> FzfLua marks <CR>",
         { desc = "FzfLua marks" },
      },
   },
}

M.terminal = {
   n = {
      ["<leader>th"] = {
         "<cmd> split | terminal <CR>",
         { desc = "[T]erminal [h]orizontal (terminal)" },
      },
      ["<leader>tv"] = {
         "<cmd> vsplit | terminal <CR>",
         { desc = "[T]erminal [v]ertical (terminal)" },
      },
      ["<leader>tf"] = {
         "<cmd> FloatermNew <CR>",
         { desc = "[T]erminal [f]float (terminal)" },
      },
   },
}

M.todo_comments = {
   n = {
      ["]t"] = {
         function()
            require("todo-comments").jump_next()
         end,
         { desc = "TODO next" },
      },
      -- You can also specify a list of valid jump keywords
      -- ["]t"] = {
      -- function()
      --    require("todo-comments").jump_next({
      --       keywords = { "ERROR", "WARNING" },
      --    })
      -- end,
      --   { desc = "TODO next" },
      -- },
      ["[t"] = {
         function()
            require("todo-comments").jump_prev()
         end,
         { desc = "TODO previous" },
      },
      ["<leader>ft"] = {
         function()
            require("todo-comments")
            require("todo-comments.fzf").todo({
               prompt = "Filter TODOs> ",
            })
         end,
         { desc = "FzfLua [t]odo" },
      },
      ["<leader>tq"] = {
         function()
            require("todo-comments")
            vim.cmd.TodoQuickFix()
         end,
         { desc = "[T]odo [q]uickfix" },
      },
      ["<leader>xt"] = {
         function()
            require("todo-comments")
            vim.cmd.TodoTrouble()
         end,
         { desc = "Trouble [t]odo" },
      },
   },
}

M.undotree = {
   n = {
      ["<leader>u"] = {
         function()
            require("undotree").open({
               command = "topleft 30vnew",
            })
         end,
         { desc = "[U]ndotree toggle" },
      },
   },
}

M.vim_tmux_navigator = {
   [{ "n", "t" }] = {
      ["<C-h>"] = { "<cmd> TmuxNavigateLeft <CR>", { desc = "Window left" } },
      ["<C-w>l"] = {
         "<cmd> TmuxNavigateRight <CR>",
         { desc = "Window right" },
      },
      ["<C-j>"] = { "<cmd> TmuxNavigateDown <CR>", { desc = "Window down" } },
      ["<C-k>"] = { "<cmd> TmuxNavigateUp <CR>", { desc = "Window up" } },
      ["<C-\\>"] = {
         "<cmd> TmuxNavigatePrevious <CR>",
         { desc = "Window previous" },
      },
   },
}

------------------------------------------------------------------------------
-- Global keymaps for key-triggered (lazy-loaded) plugins
M.background_transparency = {
   plugin = true,
   n = {
      ["<leader>br"] = {
         function()
            local state = require("core.state")
            local ui = require("core.ui")
            local new_state =
               not state.background_transparency_enabled_at_startup
            state.background_transparency_enabled_at_startup = new_state
            ui.set_background_transparency(new_state)
            -- Hack to delay message slightly so it shows
            -- **after** color-related  updates
            vim.defer_fn(function()
               vim.notify(
                  ("Background transparency: %s"):format(
                     new_state and "true" or "false"
                  ),
                  vim.log.levels.INFO,
                  { title = "core.keymaps.background_transparency" }
               )
            end, 1)
         end,
         { desc = "[B]ackground t[r]ansparency toggle" },
      },
   },
}

M.nvim_treesitter = {
   plugin = true,
   keymaps = {
      init_selection = "<leader>ss",
      -- The keymaps below become active only after init_selection is triggered
      node_incremental = "<leader>si",
      scope_incremental = "<leader>sc",
      node_decremental = "<leader>sd",
   },
}

M.outline = {
   plugin = true,
   keys = {
      {
         "<leader>so",
         "<cmd> Outline! <CR>",
         desc = "Outline [s]ymbols t[o]ggle (toggle)",
      },
   },
}

M.trouble = {
   plugin = true,
   keys = {
      {
         "<leader>xd",
         "<cmd> Trouble lsp toggle focus=false win.position=right <CR>",
         desc = "Trouble LSP [d]efinitions/references",
      },
      {
         "<leader>xl",
         "<cmd> Trouble loclist toggle <CR>",
         desc = "Trouble [l]ocation list",
      },
      {
         "<leader>xq",
         "<cmd> Trouble qflist toggle <CR>",
         desc = "Trouble [q]uickfix list",
      },
      {
         "<leader>xs",
         "<cmd> Trouble symbols toggle focus=false <CR>",
         desc = "Trouble [s]ymbols",
      },
      {
         "<leader>xx",
         "<cmd> Trouble diagnostics toggle <CR>",
         desc = "Trouble diagnostics",
      },
      {
         "<leader>xX",
         "<cmd> Trouble diagnostics toggle filter.buf=0 <CR>",
         desc = "Trouble buffer diagnostics",
      },
   },
}

M.which_key = {
   plugin = true,
   keys = {
      {
         "<leader>?",
         function()
            require("which-key").show({ global = false })
         end,
         desc = "Buffer-local keymaps (which-key)",
      },
   },
}

------------------------------------------------------------------------------
-- Buffer-local (plugin) keymaps

--- Display and execute a command in a terminal split.
---@param cmd string Command to execute
---@param display_cmd? string Command to display (defaults to cmd)
local function execute_in_terminal(cmd, display_cmd)
   vim.cmd("new")
   vim.fn.jobstart(
      "printf '%s\\n' "
         .. vim.fn.shellescape("$ " .. (display_cmd or cmd))
         .. "; "
         .. cmd,
      { term = true }
   )
end

M.compile_and_execute_current_cpp = {
   plugin = true,
   n = {
      ["<leader>cx"] = {
         function()
            local current_file = vim.fn.shellescape(vim.fn.expand("%:p"))
            local output_file =
               vim.fn.shellescape(vim.fn.expand("%:p") .. ".out")
            local is_c = vim.bo.filetype == "c"
            local compiler = is_c and "cc" or "c++"

            if vim.v.count > 0 then
               compiler = compiler
                  .. " -std="
                  .. (is_c and "c" or "c++")
                  .. vim.v.count
            end

            -- Escape dollar signs in the Make recipe to preserve literal filenames
            local rule = "%.out: %\n\t@"
               .. (compiler .. " " .. current_file .. " -o " .. output_file):gsub(
                  "%$",
                  "$$"
               )

            local cmd = "printf '%s\\n' "
               .. vim.fn.shellescape(rule)
               .. " | make -r -f - "
               .. output_file
               .. " && "
               .. output_file

            local display_cmd = compiler
               .. " "
               .. current_file
               .. " -o "
               .. output_file
               .. " && "
               .. output_file

            execute_in_terminal(cmd, display_cmd)
         end,
         { desc = "[C]ompile and e[x]ecute current C/C++ file" },
      },
   },
}

M.compile_and_execute_current_zig = {
   plugin = true,
   n = {
      ["<leader>cx"] = {
         function()
            local current_file = vim.fn.shellescape(vim.fn.expand("%:p"))
            execute_in_terminal("zig run " .. current_file)
         end,
         { desc = "[C]ompile and e[x]ecute current Zig file" },
      },
   },
}

M.execute_current_lua = {
   plugin = true,
   n = {
      ["<leader>cx"] = {
         "<cmd> source <CR>",
         { desc = "E[x]ecute current Lua buffer" },
      },
   },
   x = {
      ["<leader>cx"] = {
         ":source <CR>",
         { desc = "E[x]ecute selected Lua lines" },
      },
   },
}

M.execute_current_python = {
   plugin = true,
   n = {
      ["<leader>cx"] = {
         function()
            local current_file = vim.fn.shellescape(vim.fn.expand("%:p"))
            execute_in_terminal("python3 " .. current_file)
         end,
         { desc = "E[x]ecute current Python file" },
      },
   },
}

M.execute_current_qasm = {
   plugin = true,
   n = {
      ["<leader>cx"] = {
         function()
            local current_file = vim.fn.shellescape(vim.fn.expand("%:p"))
            execute_in_terminal(
               "qpp_qasm < " .. current_file .. " " .. vim.v.count1
            )
         end,
         { desc = "E[x]ecute with qpp_qasm" },
      },
      ["<leader>cf"] = {
         function()
            local current_file = vim.fn.shellescape(vim.fn.expand("%:p"))
            execute_in_terminal(
               "qpp_qasm < " .. current_file .. " " .. vim.v.count1 .. " psi"
            )
         end,
         { desc = "Execute with qpp_qasm, display the [f]inal state" },
      },
   },
}

M.go = {
   plugin = true,
   n = {
      ["<leader>gsj"] = {
         "<cmd> GoTagAdd json <CR>",
         { desc = "Add struct ta[gs] [j]SON" },
      },
      ["<leader>gsy"] = {
         "<cmd> GoTagAdd yaml <CR>",
         { desc = "Add struct ta[gs] [y]AML" },
      },
   },
}

M.haskell_tools = {
   plugin = true,
   n = {
      -- Hoogle search for the type signature under the cursor
      ["<leader>ts"] = {
         "<cmd> lua require('haskell-tools').hoogle.hoogle_signature() <CR>",
         { desc = "Ht [t]ype [s]ignature" },
      },

      -- Evaluate all code snippets in the current buffer
      ["<leader>ra"] = {
         "<cmd> lua require('haskell-tools').lsp.buf_eval_all() <CR>",
         { desc = "Ht [r]un [a]ll code snippets" },
      },

      -- Toggle a GHCi REPL for the current package
      ["<leader>rr"] = {
         "<cmd> lua require('haskell-tools').repl.toggle() <CR>",
         { desc = "Ht [r]EPL cu[r]rent package" },
      },

      -- Toggle a GHCi REPL for the current buffer
      ["<leader>rf"] = {
         "<cmd> lua require('haskell-tools').repl.toggle(vim.api.nvim_buf_get_name(0)) <CR>",
         { desc = "Ht [r]EPL current bu[f]fer" },
      },

      -- Quit the GHCi REPL
      ["<leader>rq"] = {
         "<cmd> lua require('haskell-tools').repl.quit() <CR>",
         { desc = "Ht [r]EPL [q]uit" },
      },
   },
}

M.nvim_dap = {
   plugin = true,
   n = {
      ["<leader>db"] = {
         "<cmd> DapToggleBreakpoint <CR>",
         { desc = "[D]AP add [b]reakpoint" },
      },
      ["<leader>dr"] = {
         "<cmd> DapContinue <CR>",
         { desc = "[D]AP sta[r]t or continue" },
      },
      ["<leader>ds"] = {
         function()
            local widgets = require("dap.ui.widgets")
            local sidebar = widgets.sidebar(widgets.scopes)
            sidebar.open()
         end,
         { desc = "[D]AP open [s]idebar" },
      },
   },
}

M.nvim_dap_ui = {
   plugin = true,
   n = {
      ["<leader>duc"] = {
         function()
            require("dapui").close()
         end,
         { desc = "[D]AP-[u]i [c]lose" },
      },
      ["<leader>duo"] = {
         function()
            require("dapui").open()
         end,
         { desc = "[D]AP-[u]i [o]pen" },
      },
   },
}

M.nvim_dap_go = {
   plugin = true,
   n = {
      ["<leader>dgt"] = {
         function()
            require("dap-go").debug_test()
         end,
         { desc = "[D]AP-[g]o debug current [t]est method/function" },
      },
      ["<leader>dgT"] = {
         function()
            require("dap-go").debug_last_test()
         end,
         { desc = "[D]AP-[g]o debug las[T] test method/function" },
      },
   },
}

M.nvim_dap_python = {
   plugin = true,
   n = {
      ["<leader>dpc"] = {
         function()
            require("dap-python").test_class()
         end,
         { desc = "[D]AP-[p]ython debug current [c]lass" },
      },
      ["<leader>dpt"] = {
         function()
            require("dap-python").test_method()
         end,
         { desc = "[D]AP-[p]ython debug current [t]est method/function" },
      },
   },
}

M.nvim_lspconfig = {
   plugin = true,
   n = {
      ["gd"] = {
         vim.lsp.buf.definition,
         { desc = "LSP [g]o to [d]efinition" },
      },
      ["gD"] = {
         vim.lsp.buf.declaration,
         { desc = "LSP [g]o to [D]eclaration" },
      },
      ["<leader>sh"] = {
         function()
            vim.lsp.buf.signature_help()
         end,
         { desc = "LSP [s]ignature [h]elp" },
      },
      ["<leader>wa"] = {
         vim.lsp.buf.add_workspace_folder,
         { desc = "LSP [w]orkspace [a]dd folder" },
      },
      ["<leader>wr"] = {
         vim.lsp.buf.remove_workspace_folder,
         { desc = "LSP delete [w]orkspace folde[r]" },
      },
      ["<leader>wl"] = {
         function()
            vim.notify(
               vim.inspect(vim.lsp.buf.list_workspace_folders()),
               vim.log.levels.DEBUG,
               { title = "core.keymaps.nvim_lspconfig" }
            )
         end,
         { desc = "LSP [w]orkspace [l]ist folders" },
      },
      ["<leader>fr"] = {
         "<cmd> FzfLua lsp_references <CR>",
         { desc = "FzfLua LSP [r]eferences" },
      },
      ["<leader>fy"] = {
         function()
            require("fzf-lua").lsp_document_symbols()
         end,
         { desc = "FzfLua LSP document s[y]mbols" },
      },
      ["<leader>ih"] = {
         function()
            if not vim.lsp.inlay_hint then
               vim.notify(
                  "LSP inlay hints not supported!",
                  vim.log.levels.WARN,
                  { title = "core.keymaps.nvim_lspconfig" }
               )
               return
            end
            vim.g.inlay_hints_enabled = not vim.g.inlay_hints_enabled
            -- Apply ONLY to buffers without local override
            for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
               if
                  vim.api.nvim_buf_is_loaded(bufnr)
                  and vim.b[bufnr].inlay_hints_enabled == nil
               then
                  vim.lsp.inlay_hint.enable(
                     vim.g.inlay_hints_enabled,
                     { bufnr = bufnr }
                  )
               end
            end
            vim.notify(
               ("LSP inlay hints (global): %s"):format(
                  vim.g.inlay_hints_enabled
               ),
               vim.log.levels.INFO,
               { title = "core.keymaps.nvim_lspconfig" }
            )
         end,
         { desc = "LSP [i]nlay [h]ints (global) toggle" },
      },
      ["<leader>iH"] = {
         function()
            if not vim.lsp.inlay_hint then
               vim.notify(
                  "LSP inlay hints not supported!",
                  vim.log.levels.WARN,
                  { title = "core.keymaps.nvim_lspconfig" }
               )
               return
            end
            local bufnr = vim.api.nvim_get_current_buf()
            vim.b.inlay_hints_enabled =
               not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
            vim.lsp.inlay_hint.enable(
               vim.b.inlay_hints_enabled,
               { bufnr = bufnr }
            )
            vim.notify(
               ("LSP inlay hints (current buffer): %s"):format(
                  vim.b.inlay_hints_enabled
               ),
               vim.log.levels.INFO,
               { title = "core.keymaps.nvim_lspconfig" }
            )
         end,
         { desc = "LSP [i]nlay [H]ints (current buffer) toggle" },
      },
      -- LSP diagnostics via virtual lines/text
      ["<leader>dl0"] = {
         function()
            local util = require("core.util")
            util.lsp_diagnostics_level_0()
         end,
         { desc = "LSP [d]iagnostics [l]evel 0 (no diagnostics)" },
      },
      ["<leader>dl1"] = {
         function()
            local util = require("core.util")
            util.lsp_diagnostics_level_1()
         end,
         { desc = "LSP [d]iagnostics [l]evel 1" },
      },
      ["<leader>dl2"] = {
         function()
            local util = require("core.util")
            util.lsp_diagnostics_level_2()
         end,
         { desc = "LSP [d]iagnostics [l]evel 2" },
      },
      ["<leader>dl3"] = {
         function()
            local util = require("core.util")
            util.lsp_diagnostics_level_3()
         end,
         { desc = "LSP [d]iagnostics [l]evel 3" },
      },
      ["<leader>dl4"] = {
         function()
            local util = require("core.util")
            util.lsp_diagnostics_level_4()
         end,
         { desc = "LSP [d]iagnostics [l]evel 4" },
      },
      ["<leader>dlt"] = {
         function()
            vim.diagnostic.enable(not vim.diagnostic.is_enabled())
         end,
         { desc = "LSP [d]iagnostics current [l]evel [t]oggle" },
      },
   },
}

M.rust_crates_nvim = {
   plugin = true,
   n = {
      ["<leader>rcu"] = {
         function()
            require("crates").upgrade_all_crates()
         end,
         { desc = "[R]ust [c]rates [u]pdate" },
      },
   },
}

M.rust_rustaceanvim = {
   plugin = true,
   n = {
      ["gra"] = {
         function()
            vim.cmd.RustLsp("codeAction") -- supports rust-analyzer's grouping
         end,
         { desc = "Rustacean code actions" },
      },
      ["K"] = {
         function()
            vim.cmd.RustLsp({ "hover", "actions" })
         end,
         { desc = "Rustacean hover" },
      },
   },
}

return M
