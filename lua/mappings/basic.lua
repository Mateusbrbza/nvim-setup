-- Basic navigation and editing mappings
local M = {}

M.setup = function()
  local map = vim.keymap.set

  -- Basic navigation
  map("n", ";", ":", { desc = "CMD enter command mode" })
  map("i", "jk", "<ESC>")
  
  -- File browser
  map("n", "<leader>fp", "<cmd>Telescope file_browser<CR>", { desc = "File Browser" })
  
  -- Dashboard
  map("n", "<leader>db", "<cmd>Nvdash<CR>", { desc = "Open Dashboard" })
end

return M
