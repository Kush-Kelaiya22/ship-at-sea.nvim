local palette = require("ship-at-sea.palette")
local highlights = require("ship-at-sea.highlights")

local M = {}

M._opts = {
  transparent = false,
  italic_comments = true,
  overrides = {},
}

---@param opts? table
function M.setup(opts)
  M._opts = vim.tbl_deep_extend("force", M._opts, opts or {})
end

--- Apply all exact Ship at Sea highlight groups and terminal ANSI colors
--- without clearing existing UI groups (safe to layer over NvChad/statuslines).
function M.apply()
  local groups = highlights.get(M._opts)
  for group, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  local t = palette.term
  local ansi = {
    t.black,
    t.red,
    t.green,
    t.yellow,
    t.blue,
    t.magenta,
    t.cyan,
    t.white,
    t.bright_black,
    t.bright_red,
    t.bright_green,
    t.bright_yellow,
    t.bright_blue,
    t.bright_magenta,
    t.bright_cyan,
    t.bright_white,
  }
  for idx, hex in ipairs(ansi) do
    vim.g["terminal_color_" .. (idx - 1)] = hex
  end
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "ship-at-sea"

  M.apply()
end

function M.palette()
  return palette
end

return M
