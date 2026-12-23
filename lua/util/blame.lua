-- Commit of the current line and GitHub URLs, on top of git blame and snacks.gitbrowse
local M = {}

local function commit()
  local file = vim.api.nvim_buf_get_name(0)
  local line = vim.fn.line "."
  local result = vim
    .system({
      "git",
      "blame",
      "--porcelain",
      ("-L%d,%d"):format(line, line),
      "--contents=-", -- The buffer, which may have unsaved changes
      "--",
      file,
    }, {
      cwd = vim.fs.dirname(file),
      stdin = vim.api.nvim_buf_get_lines(0, 0, -1, false),
    })
    :wait()

  local sha = result.code == 0 and result.stdout:match "^%x+"
  if sha and not sha:match "^0+$" then
    return sha
  end
  vim.notify("No commit for this line", vim.log.levels.WARN)
end

local function copy(text)
  vim.fn.setreg("+", text)
  vim.notify("Copied " .. text)
end

M.copy_sha = function()
  local sha = commit()
  if sha then
    copy(sha)
  end
end

M.open_commit = function()
  local sha = commit()
  if sha then
    Snacks.gitbrowse { what = "commit", commit = sha }
  end
end

M.copy_commit_url = function()
  local sha = commit()
  if sha then
    Snacks.gitbrowse { what = "commit", commit = sha, open = copy, notify = false }
  end
end

M.open_file = function() Snacks.gitbrowse { what = "permalink" } end

M.copy_file_url = function()
  Snacks.gitbrowse { what = "permalink", open = copy, notify = false }
end

return M
