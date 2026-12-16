------------------------------------------------------------------------------
-- Neovide additional initialization, executed only by a Neovide session,
-- after all other initialization is performed

local util = require("core.util")

------------------------------------------------------------------------------
-- Neovide additional options
local options = require("neovide.options")
util.set_options(options)

------------------------------------------------------------------------------
-- Scale fonts up/down with `<Command> =` and `<Command> -`, respectively
local keymaps = require("neovide.keymaps")
util.map_all_keys(keymaps, { silent = true })

------------------------------------------------------------------------------
-- Set a custom font
-- Should be set in `$XDG_CONFIG_HOME/neovide/config.toml`, see
-- https://neovide.dev/config-file.html#font
-- Alternatively, set it here by uncommenting the line below
-- vim.cmd.set("guifont=JetBrainsMono\\ Nerd\\ Font:h16")

------------------------------------------------------------------------------
-- Enable copy/paste shortcuts on Mac
-- https://neovide.dev/faq.html#how-can-i-use-cmd-ccmd-v-to-copy-and-paste
local function save()
   vim.cmd.write()
end
local function copy()
   vim.cmd([[normal! "+y]])
end
local function paste()
   vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
end
vim.keymap.set({ "n", "i", "v" }, "<D-s>", save, { desc = "Save" })
vim.keymap.set("v", "<D-c>", copy, { silent = true, desc = "Copy" })
vim.keymap.set(
   { "n", "i", "v", "c", "t" },
   "<D-v>",
   paste,
   { silent = true, desc = "Paste" }
)
