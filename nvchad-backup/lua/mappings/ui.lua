-- UI and visual enhancement mappings
local M = {}

M.setup = function()
  local map = vim.keymap.set

  -- Markdown rendering toggle (current buffer only)
  map("n", "<leader>md", function()
    if vim.bo.filetype ~= "markdown" then
      vim.notify("Not a markdown buffer", vim.log.levels.WARN)
      return
    end
    vim.cmd "RenderMarkdown buf_toggle"
  end, { desc = "Toggle Markdown view" })

  -- This worked well on macs butl lags a lot on linux, so I'm disabling it for now
  -- Smear cursor toggle
  -- map("n", "<leader>usm", function()
  --   require("smear_cursor").toggle()
  -- end, { desc = "Toggle Smear Cursor" })
end

return M
