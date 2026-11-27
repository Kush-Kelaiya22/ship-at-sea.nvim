-- NvChad base46 theme ported from rikkarth.ship-at-sea (sailor-at-sea.json)
-- Credits: Rikkarth (Ship at Sea), sainnhe (Gruvbox Material), tahayvr (matteblack.nvim)

local p = require("ship-at-sea.palette")
local ui = p.ui
local syn = p.syntax

local M = {}

M.base_30 = {
  white = ui.fg,
  darker_black = ui.darker_bg,
  black = ui.bg, -- nvim bg
  black2 = ui.bg_elevated,
  one_bg = ui.bg_highlight,
  one_bg2 = ui.bg_subtle,
  one_bg3 = ui.fg_ignored,
  grey = ui.fg_gutter,
  grey_fg = syn.comment,
  grey_fg2 = ui.fg_soft,
  light_grey = ui.fg_muted,
  red = ui.error,
  baby_pink = syn.keyword,
  pink = syn.purple,
  line = ui.border, -- vertsplit / border
  green = syn.green,
  vibrant_green = syn.aqua,
  nord_blue = syn.blue,
  blue = ui.sand,
  yellow = syn.yellow,
  sun = ui.gold,
  purple = syn.purple,
  dark_purple = syn.dark_purple,
  teal = syn.aqua,
  orange = ui.accent,
  cyan = syn.blue,
  statusline_bg = ui.bg,
  lightbg = ui.bg_highlight,
  pmenu_bg = ui.accent,
  folder_bg = ui.accent,
}

M.base_16 = {
  base00 = ui.bg,
  base01 = ui.bg_highlight,
  base02 = ui.bg_selection,
  base03 = ui.fg_gutter,
  base04 = ui.fg_muted,
  base05 = syn.fg,
  base06 = ui.fg,
  base07 = ui.fg,
  base08 = syn.keyword,
  base09 = syn.purple,
  base0A = syn.blue,
  base0B = syn.yellow,
  base0C = syn.aqua,
  base0D = syn.green,
  base0E = syn.keyword,
  base0F = syn.orange,
}

M.polish_hl = {
  defaults = {
    Normal = { fg = syn.fg, bg = ui.bg },
    MatchWord = { fg = ui.accent_hover, bg = ui.bg_selection, bold = true },
    CursorLine = { bg = ui.bg_highlight },
    CursorLineNr = { fg = ui.accent, bold = true },
    LineNr = { fg = ui.fg_gutter },
    Visual = { bg = ui.bg_selection },
    FloatBorder = { fg = ui.accent },
    PmenuSel = { bg = ui.bg_list, fg = ui.fg, bold = true },
    Search = { fg = ui.bg, bg = ui.gold },
    IncSearch = { fg = ui.bg, bg = ui.accent },
    Added = { fg = ui.gold },
    Changed = { fg = ui.accent },
    Removed = { fg = ui.error },
  },

  syntax = {
    Comment = { fg = syn.comment, italic = true },
    Identifier = { fg = syn.fg },
    Statement = { fg = syn.keyword },
    Repeat = { fg = syn.keyword },
    Operator = { fg = syn.orange },
    StorageClass = { fg = syn.orange },
    Structure = { fg = syn.orange },
    PreProc = { fg = syn.keyword },
    Include = { fg = syn.keyword },
    Define = { fg = syn.keyword },
    Macro = { fg = syn.purple },
    PreCondit = { fg = syn.keyword },
    Function = { fg = syn.green },
    String = { fg = syn.yellow },
    Character = { fg = syn.yellow },
    Type = { fg = syn.blue },
    Typedef = { fg = syn.blue },
    Number = { fg = syn.purple },
    Boolean = { fg = syn.purple },
    Constant = { fg = syn.purple },
    Special = { fg = syn.purple },
    Delimiter = { fg = syn.fg },
    Tag = { fg = syn.orange },
  },

  lsp = {
    DiagnosticError = { fg = ui.error },
    DiagnosticWarn = { fg = ui.accent },
    DiagnosticInfo = { fg = syn.blue },
    DiagnosticHint = { fg = ui.fg_muted },
  },

  tbline = {
    Tabline = { fg = ui.fg_gutter, bg = ui.bg },
    TbFill = { bg = ui.bg },
    TbBufOn = { fg = ui.fg, bg = ui.bg_highlight, bold = true },
    TbBufOff = { fg = ui.fg_gutter, bg = ui.bg },
    TbBufOnModified = { fg = ui.gold, bg = ui.bg_highlight, bold = true },
    TbBufOffModified = { fg = ui.error, bg = ui.bg },
    TbBufOnClose = { fg = ui.accent, bg = ui.bg_highlight },
    TbBufOffClose = { fg = ui.fg_gutter, bg = ui.bg },
    TbTabNewBtn = { fg = ui.fg, bg = ui.bg_highlight },
    TbTabOn = { fg = ui.accent, bg = ui.bg_highlight, bold = true },
    TbTabOff = { fg = ui.fg_gutter, bg = ui.bg },
    TbTabCloseBtn = { fg = ui.bg, bg = ui.accent },
    TBTabTitle = { fg = ui.bg, bg = ui.gold, bold = true },
    TbThemeToggleBtn = { fg = ui.fg, bg = ui.bg_highlight, bold = true },
    TbCloseAllBufsBtn = { fg = ui.bg, bg = ui.error, bold = true },
  },

  treesitter = {
    ["@comment"] = { fg = syn.comment, italic = true },
    ["@variable"] = { fg = syn.fg },
    ["@variable.parameter"] = { fg = syn.fg },
    ["@variable.member"] = { fg = syn.fg },
    ["@variable.member.key"] = { fg = syn.fg },
    ["@variable.builtin"] = { fg = syn.purple },
    ["@property"] = { fg = syn.fg },
    ["@operator"] = { fg = syn.orange },
    ["@keyword.operator"] = { fg = syn.orange },
    ["@keyword.repeat"] = { fg = syn.keyword },
    ["@keyword.storage"] = { fg = syn.orange },
    ["@keyword.import"] = { fg = syn.aqua },
    ["@keyword.directive"] = { fg = syn.keyword },
    ["@keyword.directive.define"] = { fg = syn.keyword },
    ["@module"] = { fg = syn.aqua },
    ["@character"] = { fg = syn.yellow },
    ["@function.macro"] = { fg = syn.purple },
    ["@constant.macro"] = { fg = syn.purple },
    ["@attribute"] = { fg = syn.yellow },
    ["@tag"] = { fg = syn.orange },
    ["@tag.attribute"] = { fg = syn.yellow },
    ["@tag.delimiter"] = { fg = syn.green },
    ["@punctuation.bracket"] = { fg = syn.fg },
    ["@punctuation.delimiter"] = { fg = syn.fg },
    ["@string.escape"] = { fg = syn.green },
    ["@string.regex"] = { fg = syn.green },
    ["@type.builtin"] = { fg = syn.blue },
    ["@constructor"] = { fg = syn.blue },
    ["@markup.raw"] = { fg = syn.green },
    ["@markup.link"] = { fg = syn.purple },
    ["@markup.link.url"] = { fg = syn.green, underline = true },
    ["@markup.heading.1"] = { fg = syn.keyword, bold = true },
    ["@markup.heading.2"] = { fg = syn.orange, bold = true },
    ["@markup.heading.3"] = { fg = syn.yellow, bold = true },
    ["@markup.heading.4"] = { fg = syn.green, bold = true },
    ["@markup.heading.5"] = { fg = syn.blue, bold = true },
    ["@markup.heading.6"] = { fg = syn.purple, bold = true },
  },
}

M.type = "dark"

local ok, base46 = pcall(require, "base46")
if ok then
  M = base46.override_theme(M, "ship-at-sea")
end

return M
