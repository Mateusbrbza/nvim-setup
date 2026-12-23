-- Statusline colors for the palette in use
return function()
  local c = require("theme").colors

  local function mode(color) return { a = { fg = c.black, bg = color, gui = "bold" } } end

  local theme = {
    normal = mode(c.nord_blue),
    insert = mode(c.dark_purple),
    visual = mode(c.cyan),
    replace = mode(c.orange),
    command = mode(c.green),
    terminal = mode(c.green),
  }
  theme.normal.b = { fg = c.white, bg = c.one_bg2 }
  theme.normal.c = { fg = c.light_grey, bg = c.darker_black }
  theme.inactive = theme.normal

  return theme
end
