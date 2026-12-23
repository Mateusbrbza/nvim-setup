local group = vim.api.nvim_create_augroup("UserConfig", {})

-- Remove trailing whitespace on save, except in markdown, where two spaces break the line
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  callback = function()
    if vim.bo.binary or not vim.bo.modifiable or vim.bo.filetype == "markdown" then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd [[keeppatterns %s/\s\+$//e]]
    vim.fn.winrestview(view)
  end,
})

-- "nvim <directory>" opens the dashboard inside it, instead of the Neovim directory viewer.
-- This runs before plugins load, so the dashboard starts as if there were no arguments
if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
  vim.api.nvim_set_current_dir(vim.fn.argv(0))
  vim.cmd "%argdelete"
  vim.api.nvim_buf_set_name(0, "")
end
