-- Main plugins configuration - imports modular plugin configurations
return {
  -- Import modular plugin configurations
  { import = "plugins.development" },
  { import = "plugins.markdown" },
  { import = "plugins.treesitter" },
  { import = "plugins.utilities" },
}
