local M = {}

-- Enabled servers. Add settings for each one in after/lsp/<server>.lua
local servers = {
  "cssls",
  "eslint",
  "gopls",
  "html",
  "jsonls",
  "lua_ls",
  "pyright",
  "ruff",
  "tailwindcss",
  "ts_ls",
  "yamlls",
}

local function keymaps(buf)
  local map = function(lhs, rhs, desc, opts)
    opts = vim.tbl_extend("force", { buffer = buf, desc = "LSP: " .. desc }, opts or {})
    vim.keymap.set("n", lhs, rhs, opts)
  end

  map("gd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
  map("gD", function() Snacks.picker.lsp_declarations() end, "Go to declaration")
  map(
    "gr",
    function() Snacks.picker.lsp_references() end,
    "References",
    { nowait = true }
  )
  map("gI", function() Snacks.picker.lsp_implementations() end, "Go to implementation")
  map("gy", function() Snacks.picker.lsp_type_definitions() end, "Go to type definition")
  map(
    "<leader>D",
    function() Snacks.picker.lsp_type_definitions() end,
    "Go to type definition"
  )
  map("<leader>ss", function() Snacks.picker.lsp_symbols() end, "Symbols")
  map(
    "<leader>sS",
    function() Snacks.picker.lsp_workspace_symbols() end,
    "Workspace symbols"
  )
  map("<leader>ra", vim.lsp.buf.rename, "Rename")
  vim.keymap.set({ "n", "x" }, "<leader>ca", function()
    -- Some servers also send the actions that do not apply
    vim.lsp.buf.code_action { filter = function(action) return not action.disabled end }
  end, { buffer = buf, desc = "LSP: Code actions" })
  map("<leader>wa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
  map("<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
  map(
    "<leader>wl",
    function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end,
    "List workspace folders"
  )
end

-- Show the function signature while typing its arguments
local function signature_help(client, buf)
  local provider = client.server_capabilities.signatureHelpProvider
  local triggers = provider and provider.triggerCharacters
  if not triggers then
    return
  end

  vim.api.nvim_create_autocmd("TextChangedI", {
    group = vim.api.nvim_create_augroup("LspSignature" .. buf, {}),
    buffer = buf,
    callback = function()
      local col = vim.api.nvim_win_get_cursor(0)[2]
      local typed = vim.api.nvim_get_current_line():sub(math.max(col - 1, 1), col)
      for _, char in ipairs(triggers) do
        if typed:find(char, 1, true) then
          vim.lsp.buf.signature_help {
            focusable = false,
            silent = true,
            max_height = 7,
            border = "single",
          }
          return
        end
      end
    end,
  })
end

local function diagnostics()
  local icons = require("util.icons").diagnostics
  local severity = vim.diagnostic.severity

  vim.diagnostic.config {
    virtual_text = { prefix = "\u{ea71}" },
    float = { border = "single" },
    signs = {
      text = {
        [severity.ERROR] = icons.error,
        [severity.WARN] = icons.warn,
        [severity.INFO] = icons.info,
        [severity.HINT] = icons.hint,
      },
    },
  }
  vim.keymap.set(
    "n",
    "<leader>ds",
    vim.diagnostic.setloclist,
    { desc = "Diagnostics list" }
  )
end

M.setup = function()
  diagnostics()

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLsp", {}),
    callback = function(args)
      keymaps(args.buf)
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if client then
        signature_help(client, args.buf)
      end
    end,
  })

  vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
    on_init = function(client)
      -- Treesitter handles the colors
      client.server_capabilities.semanticTokensProvider = nil
    end,
  })
  vim.lsp.enable(servers)
end

return M
