-- Options

local M = {}

M = {
   opt = {
      expandtab = true,
      tabstop = 4,
      shiftwidth = 0, -- follow tabstop
      softtabstop = -1, -- follow shiftwidth

      cursorline = true,
      number = true,
      relativenumber = true,

      signcolumn = "yes",

      hlsearch = true,
      showmode = true,
      spell = true,
      spelllang = "en_ca",

      splitbelow = true,
      splitright = true,

      inccommand = "split",
      scrolloff = 8,
      virtualedit = "block",

      foldlevel = 99,
      foldlevelstart = 99,
      foldnestmax = 10,

      -- Tree-sitter folding is set up in `lua/plugins/treesitter.lua`
      foldmethod = "indent",

      termguicolors = true,
      undofile = true,
      updatetime = 250,

      listchars = { -- special characters
         -- eol = "⏎",
         -- space = "␣",
         tab = ">-",
         trail = "⋅",
         nbsp = "~",
         extends = ">",
         precedes = "<",
      },
      list = true, -- show special characters

      -- ignorecase = true,
      -- textwidth = 80,
      -- colorcolumn = "80,120",

      winborder = "rounded",

      exrc = true,
   },
   g = {},
}

-- Improved Neovim's `ripgrep` defaults for `:grep`, if available
if vim.fn.executable("rg") == 1 then
   vim.opt.grepprg = "rg --vimgrep --smart-case --hidden"
   vim.opt.grepformat = "%f:%l:%c:%m"
end

return M
