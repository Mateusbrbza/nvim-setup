local null_ls = require "null-ls"

-- Formatting lives in configs/conform.lua, only diagnostics belong here
local sources = {}

if vim.fn.executable "golangci-lint" == 1 then
  table.insert(sources, null_ls.builtins.diagnostics.golangci_lint)
end

return { sources = sources }
