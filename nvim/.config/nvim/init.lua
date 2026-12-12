require("vim._core.ui2").enable({})

require("options")
require("keymaps")
require("plugins")
require("lsp")
require("treesitter")

vim.cmd.colorscheme("default")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
