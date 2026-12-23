-- Colorschemes built from a palette. Each file in theme/palettes needs a matching one in
-- colors/, which calls load()
local M = {
  colors = require "theme.palettes.tundra", -- Palette in use
}

-- Mix two hex colors. amount is how much of the second one goes in, from 0 to 1
M.mix = function(first, second, amount)
  local function channel(hex, index) return tonumber(hex:sub(index, index + 1), 16) end
  local result = "#"
  for _, index in ipairs { 2, 4, 6 } do
    local value = channel(first, index) * (1 - amount) + channel(second, index) * amount
    result = result .. ("%02x"):format(math.floor(value + 0.5))
  end
  return result
end

M.highlights = function()
  local c = M.colors
  local mix = M.mix
  local function tint(color, amount) return mix(color, c.black, amount or 0.9) end

  local groups = {
    -- Editor
    Normal = { fg = c.fg, bg = c.black },
    NormalFloat = { bg = c.darker_black },
    FloatBorder = { fg = c.blue },
    FloatTitle = { fg = c.white, bg = c.grey },
    WinSeparator = { fg = c.one_bg2 },
    WinBar = { bg = "NONE" },
    WinBarNC = { bg = "NONE" },
    Cursor = { fg = c.black, bg = c.fg },
    CursorLine = { bg = c.black2 },
    CursorColumn = { bg = c.one_bg },
    CursorLineNr = { fg = c.white },
    LineNr = { fg = c.grey },
    SignColumn = { fg = c.one_bg3 },
    ColorColumn = { bg = c.black2 },
    FoldColumn = { fg = c.silver, bg = "NONE" },
    Folded = { fg = c.light_grey, bg = c.black2 },
    Conceal = { bg = "NONE" },
    NonText = { fg = c.one_bg3 },
    SpecialKey = { fg = c.one_bg3 },
    Visual = { bg = c.one_bg2 },
    VisualNOS = { fg = c.lavender },
    Search = { fg = c.one_bg, bg = c.orange },
    IncSearch = { fg = c.one_bg, bg = c.yellow },
    CurSearch = { link = "IncSearch" },
    Substitute = { fg = c.one_bg, bg = c.orange },
    MatchParen = { fg = c.white, bg = c.grey },
    QuickFixLine = { bg = c.one_bg },
    Pmenu = { bg = c.one_bg },
    PmenuSbar = { bg = c.one_bg },
    PmenuSel = { fg = c.black, bg = c.red },
    PmenuThumb = { bg = c.grey },
    WildMenu = { fg = c.lavender, bg = c.orange },
    Directory = { fg = c.cyan },
    Title = { fg = c.cyan },
    Question = { fg = c.cyan },
    ModeMsg = { fg = c.green },
    MoreMsg = { fg = c.green },
    WarningMsg = { fg = c.lavender },
    ErrorMsg = { fg = c.lavender, bg = c.black },
    Error = { fg = c.black, bg = c.lavender },
    StatusLine = { bg = c.darker_black },
    StatusLineNC = { bg = c.statusline_nc },
    TabLine = { bg = c.black2 },
    TabLineFill = { bg = c.black2 },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },
    healthSuccess = { fg = c.black, bg = c.green },

    -- Syntax
    Comment = { fg = c.light_grey, italic = true },
    Boolean = { fg = c.yellow },
    Character = { fg = c.lavender },
    Conditional = { fg = c.baby_pink },
    Constant = { fg = c.orange },
    Debug = { fg = c.lavender },
    Define = { fg = c.red },
    Delimiter = { fg = c.silver },
    Exception = { fg = c.lavender },
    Float = { fg = c.yellow },
    Function = { fg = c.cyan },
    Identifier = { fg = c.lavender },
    Include = { fg = c.cyan },
    Keyword = { fg = c.red },
    Label = { fg = c.orange },
    Macro = { fg = c.lavender },
    Number = { fg = c.yellow },
    Operator = { fg = c.baby_pink },
    PreProc = { fg = c.orange },
    Repeat = { fg = c.baby_pink },
    Special = { fg = c.cyan },
    SpecialChar = { fg = c.silver },
    Statement = { fg = c.lavender },
    StorageClass = { fg = c.orange },
    String = { fg = c.green },
    Structure = { fg = c.red },
    Tag = { fg = c.orange },
    Todo = { fg = c.orange, bg = c.one_bg },
    Type = { fg = c.baby_pink },
    Typedef = { fg = c.orange },

    -- Treesitter
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.yellow },
    ["@variable.parameter"] = { fg = c.lavender },
    ["@variable.member"] = { fg = c.lavender },
    ["@property"] = { fg = c.lavender },
    ["@module"] = { fg = c.lavender },
    ["@constant"] = { fg = c.yellow },
    ["@constant.builtin"] = { fg = c.yellow },
    ["@constant.macro"] = { fg = c.lavender },
    ["@string"] = { fg = c.green },
    ["@string.regex"] = { fg = c.cyan },
    ["@string.escape"] = { fg = c.cyan },
    ["@character"] = { fg = c.lavender },
    ["@number"] = { fg = c.yellow },
    ["@number.float"] = { fg = c.yellow },
    ["@annotation"] = { fg = c.silver },
    ["@attribute"] = { fg = c.orange },
    ["@keyword"] = { fg = c.red },
    ["@keyword.function"] = { fg = c.red },
    ["@keyword.return"] = { fg = c.red },
    ["@keyword.operator"] = { fg = c.red },
    ["@keyword.conditional"] = { fg = c.red },
    ["@keyword.conditional.ternary"] = { fg = c.red },
    ["@keyword.exception"] = { fg = c.lavender },
    ["@keyword.import"] = { link = "Include" },
    ["@keyword.repeat"] = { fg = c.orange },
    ["@keyword.storage"] = { fg = c.orange },
    ["@keyword.directive"] = { fg = c.orange },
    ["@keyword.directive.define"] = { fg = c.red },
    ["@function"] = { fg = c.cyan },
    ["@function.builtin"] = { fg = c.orange },
    ["@function.macro"] = { fg = c.lavender },
    ["@function.call"] = { fg = c.cyan },
    ["@function.method"] = { fg = c.cyan },
    ["@function.method.call"] = { fg = c.cyan },
    ["@constructor"] = { fg = c.cyan },
    ["@operator"] = { fg = c.fg },
    ["@punctuation.bracket"] = { fg = c.silver },
    ["@punctuation.delimiter"] = { fg = c.silver },
    ["@tag"] = { fg = c.orange },
    ["@tag.attribute"] = { fg = c.lavender },
    ["@tag.delimiter"] = { fg = c.silver },
    ["@type.builtin"] = { fg = c.orange },
    ["@comment"] = { fg = c.grey_fg, italic = true },
    ["@comment.todo"] = { fg = c.grey, bg = c.white },
    ["@comment.warning"] = { fg = c.black2, bg = c.yellow },
    ["@comment.note"] = { fg = c.black, bg = c.blue },
    ["@comment.error"] = { fg = c.black2, bg = c.red },
    ["@diff.plus"] = { fg = c.green },
    ["@diff.minus"] = { fg = c.red },
    ["@diff.delta"] = { fg = c.light_grey },
    ["@markup.heading"] = { fg = c.cyan },
    ["@markup.raw"] = { fg = c.yellow },
    ["@markup.link"] = { fg = c.lavender },
    ["@markup.link.url"] = { fg = c.yellow, underline = true },
    ["@markup.link.label"] = { fg = c.cyan },
    ["@markup.list"] = { fg = c.lavender },
    ["@markup.strong"] = { bold = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.quote"] = { bg = c.black2 },

    -- LSP
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.green },
    DiagnosticHint = { fg = c.purple },
    LspReferenceText = { bg = c.one_bg3 },
    LspReferenceRead = { bg = c.one_bg3 },
    LspReferenceWrite = { bg = c.one_bg3 },
    LspSignatureActiveParameter = { fg = c.black, bg = c.green },
    LspInlayHint = { fg = c.light_grey, bg = c.black2 },

    -- Diff and git
    DiffAdd = { fg = c.green, bg = tint(c.green) },
    DiffChange = { fg = c.light_grey, bg = tint(c.light_grey) },
    DiffDelete = { fg = c.red, bg = tint(c.red) },
    DiffText = { fg = c.white, bg = c.black2 },

    -- Completion menu
    CmpItemAbbr = { fg = c.white },
    CmpItemAbbrMatch = { fg = c.blue, bold = true },
    CmpPmenu = { bg = c.black },
    CmpBorder = { fg = c.grey_fg },
    CmpDoc = { bg = c.black },
    CmpDocBorder = { fg = c.grey_fg },
    CmpSel = { link = "PmenuSel" },

    -- Telescope
    TelescopeNormal = { bg = "NONE" },
    TelescopeBorder = { fg = c.one_bg3 },
    TelescopePromptNormal = { bg = "NONE" },
    TelescopePromptBorder = { fg = c.one_bg3 },
    TelescopePromptPrefix = { fg = c.red, bg = "NONE" },
    TelescopePromptTitle = { fg = c.black, bg = c.red },
    TelescopeResultsTitle = { fg = c.black, bg = c.green },
    TelescopePreviewTitle = { fg = c.black, bg = c.blue },
    TelescopeSelection = { fg = c.white, bg = c.black2 },
    TelescopeMatching = { fg = c.blue, bg = c.one_bg },

    -- File tree
    NvimTreeNormal = { bg = c.darker_black },
    NvimTreeNormalNC = { bg = c.darker_black },
    NvimTreeEndOfBuffer = { fg = c.darker_black },
    NvimTreeWinSeparator = { fg = c.darker_black, bg = c.darker_black },
    NvimTreeCursorLine = { bg = c.black },
    NvimTreeFolderIcon = { fg = c.blue },
    NvimTreeFolderName = { fg = c.blue },
    NvimTreeOpenedFolderName = { fg = c.blue },
    NvimTreeEmptyFolderName = { fg = c.blue },
    NvimTreeFolderArrowOpen = { fg = c.blue },
    NvimTreeFolderArrowClosed = { fg = c.grey_fg },
    NvimTreeIndentMarker = { fg = c.one_bg2 },
    NvimTreeSpecialFile = { fg = c.yellow, bold = true },
    NvimTreeGitDirty = { fg = c.red },
    NvimTreeGitNew = { fg = c.yellow },
    NvimTreeGitDeleted = { fg = c.red },
    NvimTreeGitIgnored = { fg = c.light_grey },
    NvimTreeWindowPicker = { fg = c.red, bg = c.black2 },

    -- which-key
    WhichKey = { fg = c.blue },
    WhichKeySeparator = { fg = c.light_grey },
    WhichKeyDesc = { fg = c.red },
    WhichKeyGroup = { fg = c.green },

    -- snacks.nvim
    SnacksIndent = { fg = c.one_bg2 },
    SnacksIndentScope = { fg = c.grey },
    SnacksDashboardHeader = { fg = c.blue },
    SnacksDashboardIcon = { fg = c.light_grey },
    SnacksDashboardDesc = { fg = c.light_grey },
    SnacksDashboardKey = { fg = c.light_grey },
    SnacksDashboardFooter = { fg = c.red },
    SnacksDashboardSpecial = { fg = c.red },
    SnacksPickerDir = { fg = c.light_grey },
    SnacksPickerMatch = { fg = c.blue, bold = true },

    -- lazy.nvim and mason.nvim
    LazyH1 = { fg = c.black, bg = c.green },
    LazyH2 = { fg = c.red, bold = true, underline = true },
    LazyButton = { fg = c.silver, bg = c.one_bg },
    LazySpecial = { fg = c.blue },
    LazyCommit = { fg = c.green },
    LazyProgressDone = { fg = c.green },
    MasonHeader = { fg = c.black, bg = c.red },
    MasonHighlight = { fg = c.blue },
    MasonHighlightBlock = { fg = c.black, bg = c.green },
    MasonHighlightBlockBold = { link = "MasonHighlightBlock" },
    MasonMuted = { fg = c.light_grey },
    MasonMutedBlock = { fg = c.light_grey, bg = c.one_bg },

    -- render-markdown.nvim
    RenderMarkdownCode = { bg = c.black2 },
    RenderMarkdownCodeInline = { fg = c.yellow, bg = c.one_bg },
    RenderMarkdownTableHead = { fg = c.light_grey },
    RenderMarkdownTableRow = { fg = c.grey_fg2 },
    RenderMarkdownBullet = { fg = c.blue },
    RenderMarkdownDash = { fg = c.grey_fg },
    RenderMarkdownChecked = { fg = c.green },
    RenderMarkdownDone = { fg = c.light_grey },
  }

  for level, color in ipairs { c.blue, c.orange, c.green, c.cyan, c.purple, c.yellow } do
    groups["@markup.heading." .. level .. ".markdown"] = { fg = color, bold = true }
    groups["RenderMarkdownH" .. level] = { fg = color, bold = true }
    groups["RenderMarkdownH" .. level .. "Bg"] =
      { bg = tint(color, level == 1 and 0.8 or 0.9) }
  end

  local kinds = {
    [c.cyan] = { "Function", "Method", "Value" },
    [c.lavender] = { "Field", "Property", "TypeParameter" },
    [c.red] = { "Snippet", "Struct", "Unit", "Variable" },
    [c.orange] = { "Module" },
    [c.yellow] = { "Constant", "Event" },
    [c.green] = { "Interface", "Text" },
    [c.blue] = { "Constructor", "Enum" },
    [c.purple] = { "EnumMember" },
    [c.teal] = { "Class" },
    [c.fg] = { "Color", "File", "Folder", "Keyword", "Operator", "Reference" },
  }
  for color, names in pairs(kinds) do
    for _, name in ipairs(names) do
      groups["CmpItemKind" .. name] = { fg = color }
    end
  end

  if c.overrides then
    groups = vim.tbl_extend("force", groups, c.overrides(c))
  end

  return groups
end

M.load = function(name)
  M.colors = require("theme.palettes." .. name)

  vim.cmd "highlight clear"
  vim.o.background = "dark"
  vim.g.colors_name = name
  for name, value in pairs(M.highlights()) do
    vim.api.nvim_set_hl(0, name, value)
  end
end

-- Pick one of the themes in colors/, with live preview
M.pick = function()
  local config = vim.fn.stdpath "config"
  local items = {}
  for file in vim.fs.dir(config .. "/colors") do
    local name = vim.fn.fnamemodify(file, ":r")
    table.insert(items, {
      text = name,
      file = ("%s/lua/theme/palettes/%s.lua"):format(config, name),
    })
  end

  Snacks.picker.colorschemes { title = "Themes", finder = function() return items end }
end

return M
