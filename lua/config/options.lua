local opt = vim.opt

-- UI
opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.numberwidth = 2
opt.signcolumn = "yes"
opt.cursorline = true
opt.cursorlineopt = "number"
opt.colorcolumn = "90"
opt.laststatus = 3
opt.showmode = false
opt.ruler = false
opt.fillchars = { eob = " " }
opt.shortmess:append "sI" -- No intro screen
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"

-- Editing
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.undofile = true
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true
opt.whichwrap:append "<>[]hl" -- Move to the previous/next line at the line edges

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Treesitter folds, all open by default
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Timing
opt.timeoutlen = 400
opt.updatetime = 250

-- Unused providers
for _, provider in ipairs { "node", "python3", "perl", "ruby" } do
  vim.g["loaded_" .. provider .. "_provider"] = 0
end

vim.filetype.add {
  filename = { [".env"] = "sh", [".config"] = "sh" },
}
