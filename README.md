# ship-at-sea.nvim

A high-contrast, matte-black Neovim & **NvChad (`base46`)** colorscheme ported directly from **Sailor At Sea / Ship at Sea** (`rikkarth.ship-at-sea`) for VS Code.

## Inspiration & Credits
- **Sailor At Sea (VS Code)** by [rikkarth](https://github.com/rikkarth/ship-at-sea) — exact UI & syntax palette source
- **Gruvbox Material** by [sainnhe](https://github.com/sainnhe/gruvbox-material-vscode) — syntax contrast philosophy
- **matteblack.nvim** by [tahayvr](https://github.com/tahayvr/matteblack.nvim) — matte-black background aesthetic
- **Omarchy** — Ship at Sea wallpaper & theme identity

## Color Palette

| Role | Hex | Notes |
| --- | --- | --- |
| Background | `#070707` | Deep matte black |
| CursorLine / Border | `#231e1a` | Warm dark umber |
| Selection | `#604127` | Amber-brown highlight |
| Foreground (UI) | `#eaeaea` | Crisp light gray |
| Foreground (Syntax) | `#d4be98` | Warm Gruvbox cream |
| Primary Accent | `#f07e1b` | Lantern orange |
| Warm Gold | `#f5b56a` | Search / Git add |
| Error / Deleted | `#e64528` | High-visibility red |
| Keywords | `#ea6962` | Coral red |
| Operators / Storage / Tags | `#e78a4e` | Warm orange |
| Strings / Attributes | `#d8a657` | Ochre yellow |
| Functions / Escapes | `#a9b665` | Olive green |
| Preproc / Imports / Modules | `#89b482` | Sage aqua |
| Types / Classes | `#7daea3` | Slate teal |
| Numbers / Constants / Booleans | `#d3869b` | Dusty rose |
| Comments | `#928374` | Muted stone (italic) |

---

## NvChad (`base46`) Installation

### 1. Add the plugin in `lua/plugins/init.lua`
```lua
{
  "Kush-Kelaiya22/ship-at-sea.nvim",
  lazy = false,
  priority = 1000,
},
```

### 2. Set the theme in `lua/chadrc.lua`
```lua
M.base46 = {
  theme = "ship_at_sea",
}
```

### 3. Sync & compile highlights in Neovim
```vim
:Lazy sync
:lua require("base46").load_all_highlights()
```

> **Optional (`<leader>th` Theme Picker):** NvChad's theme picker (`nvchad.themes`) scans `base46/lua/base46/themes/` and `stdpath("config")/lua/themes/`. If you also want `ship_at_sea` to show up in `<leader>th`, create a 1-line shim at `lua/themes/ship_at_sea.lua` in your NvChad config:
> ```lua
> return require("themes.ship_at_sea")
> ```

---

## Standalone Neovim Installation (`lazy.nvim`)

```lua
{
  "Kush-Kelaiya22/ship-at-sea.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("ship-at-sea").setup({
      transparent = false,
      italic_comments = true,
      overrides = {},
    })
    vim.cmd.colorscheme("ship-at-sea")
  end,
}
```
