return {
  -- Only start in projects that have a Tailwind config file
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      "tailwind.config.js",
      "tailwind.config.cjs",
      "tailwind.config.mjs",
      "tailwind.config.ts",
    })
    if root then
      on_dir(root)
    end
  end,
}
