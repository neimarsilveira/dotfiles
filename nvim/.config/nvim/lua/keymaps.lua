vim.g.mapleader = " "

-- replaces selected text WITHOUT losing what you yanked
vim.keymap.set("x", "p", [["_dP]], { desc = "Paste over selection without losing yanked text" })

-- delete text without saving it to the register
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- clear highlighting
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear search highlighting", silent = true })

-- indentation
vim.keymap.set("v", "<", "<gv", { desc = "Unindent and keep selection" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent and keep selection" })

-- move by screen lines when text wraps (counts like 5j still move by real lines)
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'",
  { expr = true, silent = true, desc = "Down (screen line)" })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up (screen line)" })

-- centering
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result cursor centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result cursor centered" })

-- toogles
vim.keymap.set('n', '<leader>tw', '<cmd>set wrap!<cr>', { desc = 'Toggle text wrap' })
vim.keymap.set('n', '<leader>ts', function()
  local client = vim.lsp.get_clients({ name = "harper_ls", bufnr = 0 })[1]
  if not client then
    return vim.notify("harper_ls is not attached to this buffer", vim.log.levels.WARN)
  end
  local ns = vim.lsp.diagnostic.get_namespace(client.id)
  vim.diagnostic.enable(not vim.diagnostic.is_enabled({ ns_id = ns }), { ns_id = ns })
end, { desc = 'Toggle harper-ls diagnostics' })
