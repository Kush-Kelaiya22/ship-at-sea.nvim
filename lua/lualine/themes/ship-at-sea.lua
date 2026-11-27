local p = require("ship-at-sea.palette")
local ui = p.ui
local syn = p.syntax

local M = {
  normal = {
    a = { fg = ui.bg, bg = ui.accent, gui = "bold" },
    b = { fg = ui.fg, bg = ui.bg_highlight },
    c = { fg = ui.fg_muted, bg = ui.bg },
  },
  insert = {
    a = { fg = ui.bg, bg = syn.green, gui = "bold" },
    b = { fg = ui.fg, bg = ui.bg_highlight },
  },
  visual = {
    a = { fg = ui.bg, bg = syn.purple, gui = "bold" },
    b = { fg = ui.fg, bg = ui.bg_highlight },
  },
  replace = {
    a = { fg = ui.bg, bg = ui.error, gui = "bold" },
    b = { fg = ui.fg, bg = ui.bg_highlight },
  },
  command = {
    a = { fg = ui.bg, bg = ui.gold, gui = "bold" },
    b = { fg = ui.fg, bg = ui.bg_highlight },
  },
  inactive = {
    a = { fg = ui.fg_gutter, bg = ui.bg },
    b = { fg = ui.fg_gutter, bg = ui.bg },
    c = { fg = ui.fg_gutter, bg = ui.bg },
  },
}

return M
