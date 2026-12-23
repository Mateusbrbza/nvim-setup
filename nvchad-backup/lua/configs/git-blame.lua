-- Git Blame configuration
local options = {
  enabled = true,

  -- Available placeholders: <author>, <committer>, <date>, <committer-date>, <summary>, <sha>
  message_template = " <author> • <date> • <summary>",
  message_when_not_committed = " Not Committed Yet",

  -- %r = relative date (e.g., 3 days ago)
  -- %c = date and time (e.g., 09/16/98 23:48:10)
  date_format = "%r",

  highlight_group = "Comment",
  display_virtual_text = true,
  delay = 250, -- Milliseconds before showing the blame

  -- Better performance settings
  schedule_event = "CursorMoved",
  clear_event = "CursorMovedI",

  clipboard_register = "+", -- Register used by the copy commands
}

return options
