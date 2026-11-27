-- Auto-register `ship-at-sea` in NvChad's <leader>th theme picker without
-- requiring users to create a manual file in stdpath("config")/lua/themes/.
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

register_nvchad_theme()

vim.api.nvim_create_autocmd("User", {
  group = vim.api.nvim_create_augroup("ShipAtSeaNvChad", { clear = true }),
  pattern = { "VeryLazy", "NvThemeReload" },
  callback = register_nvchad_theme,
})
