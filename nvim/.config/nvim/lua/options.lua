-- Others
vim.opt.laststatus = 3       -- single status line
vim.opt.termguicolors = true -- prevent problems with colors
vim.g.netrw_banner = 0       -- remove Netrw banner
vim.opt.cursorline = true    -- highlight current line

-- Ruler
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"

-- Identation, tabs and wrap
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 15
vim.opt.wrap = true
vim.opt.smartindent = true

-- Markdown text width
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.textwidth = 80
  end,
})

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Search case and completion
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.completeopt = "menuone,noselect,fuzzy"
vim.opt.shortmess:append("c")

-- Pop up UI
vim.opt.pumborder = "rounded"
vim.opt.pumheight = 8

-- Files and backup
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true
vim.opt.autoread = true

-- Yanking
vim.opt.clipboard:append("unnamedplus") -- use system's clipboard
vim.opt.isfname:append("@-@")
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  callback = function()
    vim.hl.hl_op()
  end,
})
