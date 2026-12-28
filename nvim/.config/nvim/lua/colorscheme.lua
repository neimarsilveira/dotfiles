vim.pack.add({
  "https://github.com/kryptamine/gruber-darker-renaissance",
})

-- Default options for Gruber Darker Renaissance
require("gruber-darker-renaissance").setup({
  bold = true,
  italic = {
    strings = true,
    comments = true,
    operators = false,
    folds = true,
  },
  invert = {
    signs = false,
    tabline = false,
    visual = false,
  },
  undercurl = true,
  underline = true,
  transparent = false,         -- leave the window background to the terminal; floats stay opaque
  terminal_colors = true,      -- set `g:terminal_color_*`
  sidebars = { "qf", "help" }, -- filetypes with the darker sidebar background
  plugins = {},                -- every integration is on; set one to false, e.g. `snacks = false`
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
})

vim.cmd.colorscheme("gruber-darker-renaissance")

-- Set the color theme transparent so it uses the terminal background color
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
