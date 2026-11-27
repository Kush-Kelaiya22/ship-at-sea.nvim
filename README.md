# ship-at-sea.nvim

A high-contrast, matte-black Neovim colorscheme ported directly from **Sailor At Sea / Ship at Sea** (`rikkarth.ship-at-sea`) for VS Code. Works out of the box with **any Neovim plugin manager** (`lazy.nvim`, `packer.nvim`, `vim-plug`, `mini.deps`), **LazyVim**, **NvChad (`base46`)**, and **`lualine.nvim`**.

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

## Installation

### `lazy.nvim` (Standalone Neovim)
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

### LazyVim
```lua
{
  "Kush-Kelaiya22/ship-at-sea.nvim",
  lazy = false,
  priority = 1000,
},
{
  "LazyVim/LazyVim",
  opts = {
    colorscheme = "ship-at-sea",
  },
}
```

### NvChad (`base46`)
1. Add the plugin in `lua/plugins/init.lua`:
   ```lua
   {
     "Kush-Kelaiya22/ship-at-sea.nvim",
     lazy = false,
     priority = 1000,
   },
   ```
2. Set the theme in `lua/chadrc.lua`:
   ```lua
   M.base46 = {
     theme = "ship_at_sea",
   }
   ```
3. Sync & compile highlights in Neovim:
   ```vim
   :Lazy sync
   :lua require("base46").load_all_highlights()
   ```
   *(Optional: to include `ship_at_sea` in `<leader>th`, add a 1-line file `lua/themes/ship_at_sea.lua` in your NvChad config returning `require("themes.ship_at_sea")`.)*

### `packer.nvim`
```lua
use({
  "Kush-Kelaiya22/ship-at-sea.nvim",
  config = function()
    require("ship-at-sea").setup()
    vim.cmd.colorscheme("ship-at-sea")
  end,
})
```

### `vim-plug`
```vim
Plug 'Kush-Kelaiya22/ship-at-sea.nvim'
" After plug#end():
colorscheme ship-at-sea
```

### `mini.deps`
```lua
MiniDeps.add({ source = "Kush-Kelaiya22/ship-at-sea.nvim" })
require("ship-at-sea").setup()
vim.cmd.colorscheme("ship-at-sea")
```

---

## `lualine.nvim`
A native `lualine` theme is included:
```lua
require("lualine").setup({
  options = {
    theme = "ship-at-sea", -- or "auto"
  },
})
```
