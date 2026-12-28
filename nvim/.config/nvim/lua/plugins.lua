vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/lervag/vimtex",
  "https://github.com/abecodes/tabout.nvim",
})

-- Tabout
require("tabout").setup({})

-- =============================================================
-- MINI
-- =============================================================
-- mini surround
-- | `sa` | Add surrounding or Direct with 'saiw' |
-- | `sd` | Delete surrounding |
-- | `sr` | Replace surrounding |
-- | `sf` | Find surrounding (right) |
-- | `sF` | Find surrounding (left) |
require("mini.surround").setup()

-- mini files
local MiniFiles = require("mini.files")
MiniFiles.setup()
vim.keymap.set("n", "<leader>-", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })

-- mini notify
require("mini.notify").setup()

-- mini cmdline completion
require("mini.cmdline").setup({
  autocorrect = { enable = false }
})

--- mini picker
local MiniPick = require("mini.pick")
local MiniExtra = require("mini.extra")
MiniPick.setup()
MiniExtra.setup()

vim.keymap.set("n", "<leader>pf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })
vim.keymap.set("n", "<leader>pb", function() MiniPick.builtin.buffers() end, { desc = "Mini Buffer Picker" })
vim.keymap.set("n", "<leader>ps", function() MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end,
  { desc = "Grep word/Search word" })
vim.keymap.set("n", "<leader>ph", function() MiniPick.builtin.help() end, { desc = "Mini Help" })

vim.keymap.set("n", "<leader>pd", function() MiniExtra.pickers.diagnostic() end, { desc = "Mini Picker Diagnostics" })
vim.keymap.set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, { desc = 'Search keymaps' })
vim.keymap.set("n", "<leader>pp", function() MiniExtra.pickers.commands() end, { desc = 'Search commands' })
vim.keymap.set("n", "<leader>po", function() MiniExtra.pickers.lsp({ scope = "document_symbol" }) end,
  { desc = 'Search document symbols' })

-- mini completions
local MiniCompletion = require("mini.completion")
MiniCompletion.setup({
  lsp_completion = {
    auto_setup = true,
    process_items = function(items, base)
      return MiniCompletion.default_process_items(items, base, { filtersort = "prefix" })
    end,
  }
})

-- mini diff
local MiniDiff = require("mini.diff")
MiniDiff.setup({
  source = MiniDiff.gen_source.git({ index = false }),
})

-- mini autopairs
require("mini.pairs").setup()

-- mini move
-- Moves selection with Alt + hjkl
require("mini.move").setup()

-- mini align
-- 1. Select lines with V, 2. press `ga`, 3. press `s`, enter delimiter (`=`, `&`, etc) and hit enter.
require("mini.align").setup()

-- mini misc
local MiniMisc = require('mini.misc')
MiniMisc.setup()
MiniMisc.setup_restore_cursor() -- restor the cursor position for a file.

-- =============================================================
-- Vimtex
-- =============================================================
-- vimtex: compile, forward search (\lv) and inverse search (zathura -> nvim)
vim.g.tex_flavor = "latex"
vim.g.vimtex_view_method = "zathura"
vim.g.vimtex_quickfix_open_on_warning = 0 -- open the message window only on errors
vim.g.vimtex_compiler_method = "latexmk"

-- Fixed server socket so zathura can send inverse-search requests back
local latex_socket = vim.fn.stdpath("cache") .. "/latex.sock"
vim.fn.delete(latex_socket)
pcall(vim.fn.serverstart, latex_socket)

-- Keybindings
vim.keymap.set({ "n", "x" }, "<localleader>c", "<Plug>(vimtex-cmd-create)", { remap = true, silent = true })
