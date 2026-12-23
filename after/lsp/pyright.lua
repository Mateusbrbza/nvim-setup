return {
  settings = {
    pyright = { disableOrganizeImports = true }, -- Ruff does it
  },
  -- Use the virtual environment of the project, unless one is already active
  before_init = function(_, config)
    if vim.env.VIRTUAL_ENV or not config.root_dir then
      return
    end
    for _, name in ipairs { ".venv", "venv" } do
      local python = vim.fs.joinpath(config.root_dir, name, "bin", "python")
      if vim.fn.executable(python) == 1 then
        config.settings.python.pythonPath = python
        return
      end
    end
  end,
}
