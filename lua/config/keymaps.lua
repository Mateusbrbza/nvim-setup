-- Global keymaps. LSP keymaps that need a server live in config/lsp.lua
local map = function(mode, lhs, rhs, desc, opts)
  vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { desc = desc }, opts or {}))
end

local blame = require "util.blame"
local terminal = require "util.terminal"

-- General
map("n", ";", ":", "Command mode")
map("i", "jk", "<Esc>", "Leave insert mode")
map("n", "<Esc>", "<cmd>nohlsearch<CR>", "Clear search highlight")
map("n", "<C-s>", "<cmd>w<CR>", "Save file")
map("n", "<C-c>", "<cmd>%y+<CR>", "Copy whole file")
map("n", "<leader>n", "<cmd>set number!<CR>", "Toggle line number")
map("n", "<leader>rn", "<cmd>set relativenumber!<CR>", "Toggle relative number")
map("n", "<leader>/", "gcc", "Toggle comment", { remap = true })
map("x", "<leader>/", "gc", "Toggle comment", { remap = true })
map("n", "<leader>z", "za", "Toggle fold")
map("n", "<leader>cR", function() Snacks.rename.rename_file() end, "Rename file")

-- Cursor movement in insert mode
map("i", "<C-b>", "<Esc>^i", "Beginning of line")
map("i", "<C-e>", "<End>", "End of line")
map("i", "<C-h>", "<Left>", "Move left")
map("i", "<C-l>", "<Right>", "Move right")
map("i", "<C-j>", "<Down>", "Move down")
map("i", "<C-k>", "<Up>", "Move up")

-- Windows and tmux panes
map({ "n", "t" }, "<C-h>", "<cmd>TmuxNavigateLeft<CR>", "Window left")
map({ "n", "t" }, "<C-j>", "<cmd>TmuxNavigateDown<CR>", "Window down")
map({ "n", "t" }, "<C-k>", "<cmd>TmuxNavigateUp<CR>", "Window up")
map({ "n", "t" }, "<C-l>", "<cmd>TmuxNavigateRight<CR>", "Window right")

-- Buffers
map("n", "<leader>b", "<cmd>enew<CR>", "New buffer")
map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", "Next buffer")
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", "Previous buffer")
map("n", "<leader>x", function() Snacks.bufdelete() end, "Close buffer")

-- File tree
map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", "Toggle file tree")
map("n", "<leader>e", "<cmd>NvimTreeFocus<CR>", "Focus file tree")

-- Find
map("n", "<leader>ff", function() Snacks.picker.files() end, "Find files")
map(
  "n",
  "<leader>fa",
  function() Snacks.picker.files { hidden = true, ignored = true, follow = true } end,
  "Find all files"
)
map("n", "<leader>fw", function() Snacks.picker.grep() end, "Find word")
map("n", "<leader>fb", function() Snacks.picker.buffers() end, "Find buffers")
map("n", "<leader>fo", function() Snacks.picker.recent() end, "Recent files")
map("n", "<leader>fz", function() Snacks.picker.lines() end, "Find in buffer")
map("n", "<leader>fh", function() Snacks.picker.help() end, "Help pages")
map("n", "<leader>fp", function() Snacks.picker.explorer() end, "File browser")
map("n", "<leader>ma", function() Snacks.picker.marks() end, "Marks")
map("n", "<leader>ch", function() Snacks.picker.keymaps() end, "Keymaps")
map("n", "<leader>th", function() require("theme").pick() end, "Themes")

-- Problems
map("n", "<leader>tt", "<cmd>Trouble diagnostics toggle<CR>", "Problems")
map(
  "n",
  "<leader>tb",
  "<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
  "Problems in the buffer"
)
map("n", "<leader>tq", "<cmd>Trouble qflist toggle<CR>", "Quickfix list")

-- Format
map(
  { "n", "x" },
  "<leader>fm",
  function() require("conform").format { lsp_format = "fallback" } end,
  "Format file"
)

-- Git
map("n", "<leader>cm", function() Snacks.picker.git_log() end, "Git commits")
map("n", "<leader>gt", function() Snacks.picker.git_status() end, "Git status")
map("n", "<leader>gb", function() Snacks.picker.git_branches() end, "Git branches")
map("n", "<leader>gs", function() Snacks.picker.git_status() end, "Git status")
map("n", "<leader>gS", function() Snacks.picker.git_stash() end, "Git stash")
map("n", "<leader>gd", function() Snacks.picker.git_diff() end, "Git diff (hunks)")
map("n", "<leader>gf", function() Snacks.picker.git_log_file() end, "Git log of the file")
map({ "n", "x" }, "<leader>gB", function() Snacks.gitbrowse() end, "Open on GitHub")
map("n", "<leader>gg", function() Snacks.lazygit() end, "Lazygit")
map(
  "n",
  "<leader>glt",
  function() require("gitsigns").toggle_current_line_blame() end,
  "Blame: toggle"
)
map(
  "n",
  "<leader>gle",
  function() require("gitsigns").toggle_current_line_blame(true) end,
  "Blame: enable"
)
map(
  "n",
  "<leader>gld",
  function() require("gitsigns").toggle_current_line_blame(false) end,
  "Blame: disable"
)
map("n", "<leader>glc", blame.copy_sha, "Blame: copy SHA")
map("n", "<leader>glu", blame.open_commit, "Blame: open commit URL")
map("n", "<leader>glf", blame.open_file, "Blame: open file URL")
map("n", "<leader>glF", blame.copy_file_url, "Blame: copy file URL")
map("n", "<leader>glU", blame.copy_commit_url, "Blame: copy commit URL")

-- Terminal
map("t", "<C-x>", "<C-\\><C-n>", "Leave terminal mode")
map("n", "<leader>h", function() terminal.new "horizontal" end, "New horizontal terminal")
map("n", "<leader>v", function() terminal.new "vertical" end, "New vertical terminal")
map(
  { "n", "t" },
  "<A-h>",
  function() terminal.toggle "horizontal" end,
  "Toggle horizontal terminal"
)
map(
  { "n", "t" },
  "<A-v>",
  function() terminal.toggle "vertical" end,
  "Toggle vertical terminal"
)
map(
  { "n", "t" },
  "<A-i>",
  function() terminal.toggle "float" end,
  "Toggle floating terminal"
)
map("n", "<leader>pt", terminal.pick, "Pick terminal")

-- Dashboard and help
map("n", "<leader>db", function() Snacks.dashboard.open() end, "Dashboard")
map("n", "<leader>wK", "<cmd>WhichKey<CR>", "All keymaps")
map(
  "n",
  "<leader>wk",
  function() vim.cmd("WhichKey " .. vim.fn.input "WhichKey: ") end,
  "Query keymap"
)

-- Markdown
map("n", "<leader>md", function()
  if vim.bo.filetype ~= "markdown" then
    vim.notify("Not a markdown buffer", vim.log.levels.WARN)
    return
  end
  vim.cmd "RenderMarkdown buf_toggle"
end, "Toggle Markdown view")

local M = {}

-- Git hunks, set by gitsigns on the buffers of a repository
M.hunks = function(buf)
  local gitsigns = require "gitsigns"
  local function hunk(mode, lhs, rhs, desc) map(mode, lhs, rhs, desc, { buffer = buf }) end

  -- Keep the native ]c and [c in diff mode
  local function jump(key, direction)
    return function()
      if vim.wo.diff then
        vim.cmd.normal { key, bang = true }
      else
        gitsigns.nav_hunk(direction)
      end
    end
  end
  local function selection() return { vim.fn.line ".", vim.fn.line "v" } end

  hunk("n", "]c", jump("]c", "next"), "Next hunk")
  hunk("n", "[c", jump("[c", "prev"), "Previous hunk")
  hunk("n", "<leader>ghs", gitsigns.stage_hunk, "Stage or unstage hunk")
  hunk("n", "<leader>ghr", gitsigns.reset_hunk, "Discard hunk")
  hunk("x", "<leader>ghs", function() gitsigns.stage_hunk(selection()) end, "Stage lines")
  hunk(
    "x",
    "<leader>ghr",
    function() gitsigns.reset_hunk(selection()) end,
    "Discard lines"
  )
  hunk("n", "<leader>ghS", gitsigns.stage_buffer, "Stage file")
  hunk("n", "<leader>ghp", gitsigns.preview_hunk, "Preview hunk")
  hunk("n", "<leader>ghd", gitsigns.diffthis, "Diff of the file")
end

return M
