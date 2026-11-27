-- Exact color palette extracted from rikkarth.ship-at-sea (sailor-at-sea.json)
local M = {}

M.ui = {
  darker_bg = "#050505",
  bg = "#070707",
  bg_alt = "#0c0a09",
  bg_elevated = "#14110e",
  bg_highlight = "#231e1a",
  bg_subtle = "#2d2621",
  bg_selection = "#604127",
  bg_list = "#261B12",
  fg = "#eaeaea",
  fg_muted = "#bfafa4",
  fg_soft = "#a8998a",
  fg_gutter = "#6e625a",
  fg_ignored = "#3f352d",
  accent = "#f07e1b",
  accent_hover = "#f28e43",
  gold = "#f5b56a",
  sand = "#d0a46c",
  error = "#e64528",
  border = "#231e1a",
}

M.syntax = {
  keyword = "#ea6962",
  orange = "#e78a4e",
  yellow = "#d8a657",
  green = "#a9b665",
  aqua = "#89b482",
  blue = "#7daea3",
  purple = "#d3869b",
  dark_purple = "#b16286",
  fg = "#d4be98",
  comment = "#928374",
}

M.diff = {
  add_bg = "#261f12",
  change_bg = "#261b12",
  delete_bg = "#261210",
}

M.term = {
  black = "#231e1a",
  red = "#e64528",
  green = "#f5b56a",
  yellow = "#f07e1b",
  blue = "#d0a46c",
  magenta = "#f28e43",
  cyan = "#bfafa4",
  white = "#eaeaea",
  bright_black = "#6e625a",
  bright_red = "#e64528",
  bright_green = "#f5b56a",
  bright_yellow = "#f07e1b",
  bright_blue = "#d0a46c",
  bright_magenta = "#f28e43",
  bright_cyan = "#bfafa4",
  bright_white = "#eaeaea",
}

-- Flat convenience aliases
M.none = "NONE"
M.bg = M.ui.bg
M.fg = M.ui.fg

return M
