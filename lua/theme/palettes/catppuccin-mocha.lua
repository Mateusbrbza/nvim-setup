-- Catppuccin Mocha (MIT), https://catppuccin.com/palette
return {
  -- Backgrounds, dark to light
  darker_black = "#181825", -- Mantle
  black = "#1e1e2e", -- Base, editor background
  black2 = "#26273a",
  one_bg = "#2a2b3c",
  one_bg2 = "#313244", -- Surface 0
  one_bg3 = "#45475a", -- Surface 1
  statusline_nc = "#1e1e2e",

  -- Greys, dark to light
  grey = "#45475a",
  grey_fg = "#6c7086", -- Overlay 0
  grey_fg2 = "#585b70", -- Surface 2
  light_grey = "#7f849c", -- Overlay 1
  muted = "#7f849c",
  silver = "#9399b2", -- Overlay 2
  fg = "#cdd6f4", -- Text
  white = "#cdd6f4",

  -- Colors
  red = "#f38ba8",
  pink = "#f5c2e7",
  baby_pink = "#f2cdcd", -- Flamingo
  orange = "#fab387", -- Peach
  yellow = "#f9e2af",
  sun = "#f5e0dc", -- Rosewater
  green = "#a6e3a1",
  teal = "#94e2d5",
  cyan = "#89dceb", -- Sky
  blue = "#89b4fa",
  nord_blue = "#89b4fa",
  purple = "#cba6f7", -- Mauve
  dark_purple = "#cba6f7",
  lavender = "#b4befe",

  -- Syntax follows the Catppuccin style guide instead of the Tundra roles
  overrides = function(c)
    local maroon = "#eba0ac"
    local keyword, func = { fg = c.purple }, { fg = c.blue }
    local constant, type = { fg = c.orange }, { fg = c.yellow }
    local operator = { fg = c.cyan }

    local groups = {
      Error = { fg = c.red },
      ErrorMsg = { fg = c.red },
      WarningMsg = { fg = c.yellow },
      PmenuSel = { bg = c.one_bg3, bold = true },
      Boolean = constant,
      Character = { fg = c.teal },
      Constant = constant,
      Float = constant,
      Function = func,
      Identifier = { fg = c.baby_pink },
      Include = keyword,
      Label = { fg = "#74c7ec" }, -- Sapphire
      Macro = keyword,
      Number = constant,
      Operator = operator,
      PreProc = { fg = c.pink },
      Special = { fg = c.pink },
      StorageClass = type,
      Structure = type,
      Tag = { fg = c.blue },
      Type = type,
      Typedef = type,

      ["@variable.builtin"] = { fg = c.red },
      ["@variable.parameter"] = { fg = maroon },
      ["@module"] = { fg = c.yellow, italic = true },
      ["@constant"] = constant,
      ["@constant.builtin"] = constant,
      ["@constant.macro"] = keyword,
      ["@character"] = { fg = c.teal },
      ["@number"] = constant,
      ["@number.float"] = constant,
      ["@string.regex"] = { fg = c.pink },
      ["@string.escape"] = { fg = c.pink },
      ["@attribute"] = constant,
      ["@function"] = func,
      ["@function.builtin"] = constant,
      ["@function.macro"] = { fg = c.teal },
      ["@function.call"] = func,
      ["@function.method"] = func,
      ["@function.method.call"] = func,
      ["@constructor"] = type,
      ["@operator"] = operator,
      ["@type.builtin"] = keyword,
      ["@tag"] = { fg = c.blue },
      ["@tag.attribute"] = { fg = c.yellow, italic = true },
      ["@tag.delimiter"] = { fg = c.teal },
      ["@markup.raw"] = { fg = c.green },
      ["@markup.link"] = { fg = c.lavender },
      ["@markup.link.url"] = { fg = c.blue, underline = true },
      ["@markup.list"] = { fg = c.teal },

      DiagnosticInfo = { fg = c.cyan },
      DiagnosticHint = { fg = c.teal },
    }

    for _, name in ipairs {
      "Conditional",
      "Define",
      "Exception",
      "Keyword",
      "Repeat",
      "Statement",
    } do
      groups[name] = keyword
    end
    for _, name in ipairs {
      "@keyword",
      "@keyword.conditional",
      "@keyword.conditional.ternary",
      "@keyword.exception",
      "@keyword.function",
      "@keyword.operator",
      "@keyword.repeat",
      "@keyword.return",
      "@keyword.storage",
      "@keyword.directive.define",
    } do
      groups[name] = keyword
    end

    return groups
  end,
}
