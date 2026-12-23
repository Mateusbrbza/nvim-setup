local config_files = {
  "tailwind.config.js",
  "tailwind.config.cjs",
  "tailwind.config.mjs",
  "tailwind.config.ts",
}

-- Tailwind v4 needs no config file, so look for it in the dependencies
local function depends_on_tailwind(name, dir)
  if name ~= "package.json" then
    return false
  end
  local file = io.open(vim.fs.joinpath(dir, name))
  if not file then
    return false
  end
  local content = file:read "*a"
  file:close()
  return content:find('"tailwindcss"', 1, true) ~= nil
end

return {
  -- Only start in projects that use Tailwind
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, config_files)
      or vim.fs.root(bufnr, depends_on_tailwind)
    if root then
      on_dir(root)
    end
  end,
}
