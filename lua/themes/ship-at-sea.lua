-- NvChad base46 theme ported from rikkarth.ship-at-sea (sailor-at-sea.json)
-- Credits: Rikkarth (Ship at Sea), sainnhe (Gruvbox Material), tahayvr (matteblack.nvim)

local M = {}

M.base_30 = {
  white = "#eaeaea",
  darker_black = "#050505",
  black = "#070707", -- nvim bg
  black2 = "#14110e",
  one_bg = "#231e1a",
  one_bg2 = "#2d2621",
  one_bg3 = "#3f352d",
  grey = "#6e625a",
  grey_fg = "#928374",
  grey_fg2 = "#a8998a",
  light_grey = "#bfafa4",
  red = "#e64528",
  baby_pink = "#ea6962",
  pink = "#d3869b",
  line = "#231e1a", -- vertsplit / border
  green = "#a9b665",
  vibrant_green = "#89b482",
  nord_blue = "#7daea3",
  blue = "#d0a46c",
  yellow = "#d8a657",
  sun = "#f5b56a",
  purple = "#d3869b",
  dark_purple = "#b16286",
  teal = "#89b482",
  orange = "#f07e1b",
  cyan = "#7daea3",
  statusline_bg = "#070707",
  lightbg = "#231e1a",
  pmenu_bg = "#f07e1b",
  folder_bg = "#f07e1b",
}

M.base_16 = {
  base00 = "#070707",
  base01 = "#231e1a",
  base02 = "#604127",
  base03 = "#6e625a",
  base04 = "#bfafa4",
  base05 = "#d4be98",
  base06 = "#eaeaea",
  base07 = "#eaeaea",
  base08 = "#ea6962",
  base09 = "#d3869b",
  base0A = "#7daea3",
  base0B = "#d8a657",
  base0C = "#89b482",
  base0D = "#a9b665",
  base0E = "#ea6962",
  base0F = "#e78a4e",
}

M.polish_hl = {
  defaults = {
    Normal = { fg = "#d4be98", bg = "#070707" },
    MatchWord = { fg = "#f28e43", bg = "#604127", bold = true },
    CursorLine = { bg = "#231e1a" },
    CursorLineNr = { fg = "#f07e1b", bold = true },
    LineNr = { fg = "#6e625a" },
    Visual = { bg = "#604127" },
    FloatBorder = { fg = "#f07e1b" },
    PmenuSel = { bg = "#261B12", fg = "#eaeaea", bold = true },
    Search = { fg = "#070707", bg = "#f5b56a" },
    IncSearch = { fg = "#070707", bg = "#f07e1b" },
    Added = { fg = "#f5b56a" },
    Changed = { fg = "#f07e1b" },
    Removed = { fg = "#e64528" },
  },

  syntax = {
    Comment = { fg = "#928374", italic = true },
    Identifier = { fg = "#d4be98" },
    Statement = { fg = "#ea6962" },
    Repeat = { fg = "#ea6962" },
    Operator = { fg = "#e78a4e" },
    StorageClass = { fg = "#e78a4e" },
    Structure = { fg = "#e78a4e" },
    PreProc = { fg = "#ea6962" },
    Include = { fg = "#ea6962" },
    Define = { fg = "#ea6962" },
    PreCondit = { fg = "#ea6962" },
    Macro = { fg = "#d3869b" },
    Function = { fg = "#a9b665" },
    String = { fg = "#d8a657" },
    Character = { fg = "#d8a657" },
    Type = { fg = "#7daea3" },
    Typedef = { fg = "#7daea3" },
    Number = { fg = "#d3869b" },
    Boolean = { fg = "#d3869b" },
    Constant = { fg = "#d3869b" },
    Special = { fg = "#d3869b" },
    Delimiter = { fg = "#d4be98" },
    Tag = { fg = "#e78a4e" },
  },

  lsp = {
    DiagnosticError = { fg = "#e64528" },
    DiagnosticWarn = { fg = "#f07e1b" },
    DiagnosticInfo = { fg = "#7daea3" },
    DiagnosticHint = { fg = "#bfafa4" },
  },

  treesitter = {
    ["@comment"] = { fg = "#928374", italic = true },
    ["@variable"] = { fg = "#d4be98" },
    ["@variable.parameter"] = { fg = "#d4be98" },
    ["@variable.member"] = { fg = "#d4be98" },
    ["@variable.member.key"] = { fg = "#d4be98" },
    ["@variable.builtin"] = { fg = "#d3869b" },
    ["@property"] = { fg = "#d4be98" },
    ["@operator"] = { fg = "#e78a4e" },
    ["@keyword.operator"] = { fg = "#e78a4e" },
    ["@keyword.repeat"] = { fg = "#ea6962" },
    ["@keyword.storage"] = { fg = "#e78a4e" },
    ["@keyword.import"] = { fg = "#89b482" },
    ["@keyword.import.c"] = { fg = "#ea6962" },
    ["@keyword.import.cpp"] = { fg = "#ea6962" },
    ["@keyword.directive"] = { fg = "#ea6962" },
    ["@keyword.directive.define"] = { fg = "#ea6962" },
    ["@module"] = { fg = "#89b482" },
    ["@character"] = { fg = "#d8a657" },
    ["@function.macro"] = { fg = "#d3869b" },
    ["@constant.macro"] = { fg = "#d3869b" },
    ["@attribute"] = { fg = "#d8a657" },
    ["@tag"] = { fg = "#e78a4e" },
    ["@tag.attribute"] = { fg = "#d8a657" },
    ["@tag.delimiter"] = { fg = "#a9b665" },
    ["@punctuation.bracket"] = { fg = "#d4be98" },
    ["@punctuation.delimiter"] = { fg = "#d4be98" },
    ["@string.escape"] = { fg = "#a9b665" },
    ["@string.regex"] = { fg = "#a9b665" },
    ["@type.builtin"] = { fg = "#7daea3" },
    ["@constructor"] = { fg = "#7daea3" },
    ["@markup.raw"] = { fg = "#a9b665" },
    ["@markup.link"] = { fg = "#d3869b" },
    ["@markup.link.url"] = { fg = "#a9b665", underline = true },
    ["@markup.heading.1"] = { fg = "#ea6962", bold = true },
    ["@markup.heading.2"] = { fg = "#e78a4e", bold = true },
    ["@markup.heading.3"] = { fg = "#d8a657", bold = true },
    ["@markup.heading.4"] = { fg = "#a9b665", bold = true },
    ["@markup.heading.5"] = { fg = "#7daea3", bold = true },
    ["@markup.heading.6"] = { fg = "#d3869b", bold = true },
  },
}

M.type = "dark"

local ok, base46 = pcall(require, "base46")
if ok then
  M = base46.override_theme(M, "ship-at-sea")
end

return M
