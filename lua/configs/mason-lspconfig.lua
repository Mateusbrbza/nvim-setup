-- language servers
local servers = {
  "ts_ls",
  "tailwindcss",
  "eslint",
  "html",
  "gopls",
}

-- List of servers to ignore during install
local ignore_install = { "golangci-lint", "goimports" }

-- Helper function to find if value is in table.
local function table_contains(table, value)
    for _, v in ipairs(table) do
        if v == value then
            return true
        end
    end
    return false
end

-- Build a list of lsp servers to install minus the ignored list.
local all_servers = {}
for _, s in ipairs(servers) do
    if not table_contains(ignore_install, s) then
        table.insert(all_servers, s)
    end
end

require("mason-lspconfig").setup({
    ensure_installed = all_servers,
    automatic_installation = false,
    -- golangci-lint diagnostics come from none-ls (configs/null-ls.lua)
    automatic_enable = { exclude = { "golangci_lint_ls" } },
})
