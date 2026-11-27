-- Auto-register `ship-at-sea` in NvChad's <leader>th theme picker and apply
-- exact Ship at Sea highlight groups whenever NvChad activates it.
local function register_nvchad_theme()
  local ok, nv_utils = pcall(require, "nvchad.utils")
  if not ok or type(nv_utils) ~= "table" or type(nv_utils.list_themes) ~= "function" then
    return
  end

  if nv_utils._ship_at_sea_patched then
    return
  end

  local orig_list_themes = nv_utils.list_themes
  nv_utils.list_themes = function(...)
    local themes = orig_list_themes(...)
    if type(themes) == "table" and not vim.tbl_contains(themes, "ship-at-sea") then
      table.insert(themes, "ship-at-sea")
      table.sort(themes)
    end
    return themes
  end
  nv_utils._ship_at_sea_patched = true
end

local function apply_if_nvchad_active()
  local ok, nvconfig = pcall(require, "nvconfig")
  if ok and type(nvconfig) == "table" and type(nvconfig.base46) == "table" then
    if nvconfig.base46.theme == "ship-at-sea" then
      require("ship-at-sea").apply()
    end
  end
end

register_nvchad_theme()
vim.schedule(apply_if_nvchad_active)

local group = vim.api.nvim_create_augroup("ShipAtSeaNvChad", { clear = true })

vim.api.nvim_create_autocmd("UIEnter", {
  group = group,
  callback = function()
    vim.schedule(apply_if_nvchad_active)
  end,
})

vim.api.nvim_create_autocmd("User", {
  group = group,
  pattern = { "VeryLazy", "NvThemeReload" },
  callback = function()
    register_nvchad_theme()
    vim.schedule(apply_if_nvchad_active)
  end,
})
