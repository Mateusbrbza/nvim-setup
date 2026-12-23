-- Buffer tabs colors for the palette in use
return function()
  local c = require("theme").colors

  local off = { fg = c.light_grey, bg = c.black2 }
  local on = { fg = c.white, bg = c.black, bold = false, italic = false }

  local highlights = {
    fill = { bg = c.black2 },
    background = off,
    buffer_visible = off,
    buffer_selected = on,
    close_button = off,
    close_button_visible = off,
    close_button_selected = { fg = c.red, bg = c.black },
    modified = { fg = c.red, bg = c.black2 },
    modified_visible = { fg = c.red, bg = c.black2 },
    modified_selected = { fg = c.green, bg = c.black },
    separator = { fg = c.black2, bg = c.black2 },
    separator_visible = { fg = c.black2, bg = c.black2 },
    separator_selected = { fg = c.black, bg = c.black },
    indicator_visible = { fg = c.black2, bg = c.black2 },
    indicator_selected = { fg = c.black, bg = c.black },
    duplicate = off,
    duplicate_visible = off,
    duplicate_selected = on,
    tab = off,
    tab_selected = { fg = c.red, bg = c.black },
    tab_separator = { fg = c.black2, bg = c.black2 },
    tab_separator_selected = { fg = c.black, bg = c.black },
    tab_close = { fg = c.red, bg = c.black2 },
  }

  return highlights
end
