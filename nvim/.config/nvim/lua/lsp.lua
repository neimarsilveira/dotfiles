require("mason").setup() -- Installs LSPs for us

-- LSP keymaps
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>=", vim.lsp.buf.format, { desc = "Format Local buffer" })
vim.keymap.set("n", "<leader>df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- Inline diagnostics
vim.diagnostic.config({ virtual_text = true })

-- Completion with mini.completion
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())
vim.lsp.config("*", { capabilities = capabilities })

-- Autoformat
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    local mode = vim.api.nvim_get_mode().mode
    local filetype = vim.bo.filetype
    local has_formatter = #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/formatting" }) > 0
    if vim.bo.modified == true and mode == 'n' and filetype ~= "oil" and has_formatter then
      vim.cmd('lua vim.lsp.buf.format()')
    else
    end
  end
})

-- Markdown autoformat with dprint
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function(args)
    if vim.bo[args.buf].filetype ~= "markdown" then
      return
    end
    local input = table.concat(vim.api.nvim_buf_get_lines(args.buf, 0, -1, false), "\n") .. "\n"
    local result = vim.system({ "dprint", "fmt", "--stdin", "md" }, { stdin = input, text = true }):wait()
    if result.code ~= 0 or not result.stdout then
      vim.notify("dprint: " .. (result.stderr or "format failed"), vim.log.levels.WARN)
      return
    end
    local formatted = result.stdout:gsub("\n$", "")
    if formatted == input:gsub("\n$", "") then
      return
    end
    local view = vim.fn.winsaveview()
    vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, vim.split(formatted, "\n", { plain = true }))
    vim.fn.winrestview(view)
  end
})

------------------------------------------------------------
-- LSP configs
------------------------------------------------------------

-- Lua
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
    },
  },
})

-- Harper
vim.lsp.config("harper_ls", {
  settings = {
    ["harper-ls"] = {
      diagnosticSeverity = "warning",
      linters = {
        UseTitleCase = false, -- harper sometimes wrongly treats bullet items as headings
      },
    },
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "harper_ls" then
      vim.diagnostic.enable(false, { ns_id = vim.lsp.diagnostic.get_namespace(client.id) })
    end
  end,
})


--- Python
vim.lsp.config('pylsp', {
  settings = {
    pylsp = {
      plugins = {
        ruff = { enabled = true },
        autopep8 = { enabled = false },
        flake8 = { enabled = false },
        mccabe = { enabled = false },
        pycodestyle = { enabled = false },
        pyflakes = { enabled = false },
        pylint = { enabled = false },
        yapf = { enabled = false },
      }
    }
  }
})

------------------------------------------------------------
-- LSP enable
------------------------------------------------------------
vim.lsp.enable({
  "lua_ls",
  "marksman",
  "clangd",
  "pylsp",
  "ruff",
  "harper_ls"
})
