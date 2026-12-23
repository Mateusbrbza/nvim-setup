local path = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(path) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  local out =
    vim.fn.system { "git", "clone", "--filter=blob:none", "--branch=stable", repo, path }
  if vim.v.shell_error ~= 0 then
    error("Could not clone lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(path)

require("lazy").setup {
  spec = { { import = "plugins" } },
  defaults = { lazy = true },
  install = { colorscheme = { "tundra" } },
  change_detection = { notify = false },
  rocks = { enabled = false },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
}
