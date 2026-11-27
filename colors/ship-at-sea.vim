" Ship at Sea colorscheme for Vim & Neovim
" Ported from rikkarth.ship-at-sea (sailor-at-sea.json)

if has('nvim')
  lua require('ship-at-sea').load()
  finish
endif

hi clear
if exists('syntax_on')
  syntax reset
endif

set background=dark
let g:colors_name = 'ship-at-sea'

" Core UI
hi Normal         guifg=#d4be98 guibg=#070707 ctermfg=187 ctermbg=232 gui=NONE cterm=NONE
hi NormalNC       guifg=#d4be98 guibg=#070707 ctermfg=187 ctermbg=232 gui=NONE cterm=NONE
hi VertSplit      guifg=#231e1a guibg=#070707 ctermfg=235 ctermbg=232 gui=NONE cterm=NONE
hi Cursor         guifg=#070707 guibg=#eaeaea ctermfg=232 ctermbg=255 gui=NONE cterm=NONE
hi lCursor        guifg=#070707 guibg=#eaeaea ctermfg=232 ctermbg=255 gui=NONE cterm=NONE
hi CursorIM       guifg=#070707 guibg=#eaeaea ctermfg=232 ctermbg=255 gui=NONE cterm=NONE
hi CursorLine     guibg=#231e1a ctermbg=235 gui=NONE cterm=NONE
hi CursorColumn   guibg=#231e1a ctermbg=235 gui=NONE cterm=NONE
hi ColorColumn    guibg=#231e1a ctermbg=235 gui=NONE cterm=NONE
hi LineNr         guifg=#6e625a ctermfg=242 gui=NONE cterm=NONE
hi CursorLineNr   guifg=#f07e1b ctermfg=208 gui=bold cterm=bold
hi SignColumn     guifg=#6e625a guibg=#070707 ctermfg=242 ctermbg=232 gui=NONE cterm=NONE
hi FoldColumn     guifg=#6e625a guibg=#070707 ctermfg=242 ctermbg=232 gui=NONE cterm=NONE
hi Folded         guifg=#bfafa4 guibg=#231e1a ctermfg=249 ctermbg=235 gui=NONE cterm=NONE
hi NonText        guifg=#3f352d ctermfg=237 gui=NONE cterm=NONE
hi SpecialKey     guifg=#3f352d ctermfg=237 gui=NONE cterm=NONE
hi EndOfBuffer    guifg=#3f352d ctermfg=237 gui=NONE cterm=NONE
hi Visual         guibg=#604127 ctermbg=94 gui=NONE cterm=NONE
hi VisualNOS      guibg=#604127 ctermbg=94 gui=NONE cterm=NONE
hi Search         guifg=#070707 guibg=#f5b56a ctermfg=232 ctermbg=215 gui=bold cterm=bold
hi IncSearch      guifg=#070707 guibg=#f07e1b ctermfg=232 ctermbg=208 gui=bold cterm=bold
hi MatchParen     guifg=#f07e1b guibg=#604127 ctermfg=208 ctermbg=94 gui=bold cterm=bold
hi Pmenu          guifg=#eaeaea guibg=#231e1a ctermfg=255 ctermbg=235 gui=NONE cterm=NONE
hi PmenuSel       guifg=#eaeaea guibg=#261B12 ctermfg=255 ctermbg=234 gui=bold cterm=bold
hi PmenuSbar      guibg=#231e1a ctermbg=235
hi PmenuThumb     guibg=#6e625a ctermbg=242
hi WildMenu       guifg=#070707 guibg=#f07e1b ctermfg=232 ctermbg=208 gui=bold cterm=bold
hi StatusLine     guifg=#bfafa4 guibg=#070707 ctermfg=249 ctermbg=232 gui=NONE cterm=NONE
hi StatusLineNC   guifg=#6e625a guibg=#070707 ctermfg=242 ctermbg=232 gui=NONE cterm=NONE
hi TabLine        guifg=#bfafa4 guibg=#070707 ctermfg=249 ctermbg=232 gui=NONE cterm=NONE
hi TabLineFill    guibg=#070707 ctermbg=232
hi TabLineSel     guifg=#eaeaea guibg=#231e1a ctermfg=255 ctermbg=235 gui=bold cterm=bold
hi Directory      guifg=#7daea3 ctermfg=109 gui=bold cterm=bold
hi Title          guifg=#f07e1b ctermfg=208 gui=bold cterm=bold
hi Question       guifg=#a9b665 ctermfg=143 gui=NONE cterm=NONE
hi MoreMsg        guifg=#a9b665 ctermfg=143 gui=NONE cterm=NONE
hi ModeMsg        guifg=#f07e1b ctermfg=208 gui=bold cterm=bold
hi ErrorMsg       guifg=#e64528 ctermfg=166 gui=bold cterm=bold
hi WarningMsg     guifg=#f07e1b ctermfg=208 gui=bold cterm=bold
hi QuickFixLine   guibg=#261B12 ctermbg=234 gui=bold cterm=bold
hi Conceal        guifg=#6e625a ctermfg=242

" Spell
hi SpellBad       guisp=#e64528 gui=undercurl ctermfg=166 cterm=underline
hi SpellCap       guisp=#f07e1b gui=undercurl ctermfg=208 cterm=underline
hi SpellLocal     guisp=#7daea3 gui=undercurl ctermfg=109 cterm=underline
hi SpellRare      guisp=#d3869b gui=undercurl ctermfg=175 cterm=underline

" Diff
hi DiffAdd        guifg=#f5b56a guibg=#261f12 ctermfg=215 ctermbg=234
hi DiffChange     guifg=#f07e1b guibg=#261b12 ctermfg=208 ctermbg=234
hi DiffDelete     guifg=#e64528 guibg=#261210 ctermfg=166 ctermbg=52
hi DiffText       guifg=#eaeaea guibg=#604127 ctermfg=255 ctermbg=94

" Syntax (Gruvbox Dark Hard Flat / Sailor at Sea)
hi Comment        guifg=#928374 ctermfg=245 gui=italic cterm=italic
hi SpecialComment guifg=#928374 ctermfg=245 gui=bold,italic cterm=bold,italic
hi Constant       guifg=#d3869b ctermfg=175 gui=NONE cterm=NONE
hi String         guifg=#d8a657 ctermfg=179 gui=NONE cterm=NONE
hi Character      guifg=#d8a657 ctermfg=179 gui=NONE cterm=NONE
hi Number         guifg=#d3869b ctermfg=175 gui=NONE cterm=NONE
hi Boolean        guifg=#d3869b ctermfg=175 gui=NONE cterm=NONE
hi Float          guifg=#d3869b ctermfg=175 gui=NONE cterm=NONE
hi Identifier     guifg=#d4be98 ctermfg=187 gui=NONE cterm=NONE
hi Function       guifg=#a9b665 ctermfg=143 gui=NONE cterm=NONE
hi Statement      guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Conditional    guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Repeat         guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Label          guifg=#89b482 ctermfg=108 gui=NONE cterm=NONE
hi Operator       guifg=#e78a4e ctermfg=173 gui=NONE cterm=NONE
hi Keyword        guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Exception      guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi PreProc        guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Include        guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Define         guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Macro          guifg=#d3869b ctermfg=175 gui=NONE cterm=NONE
hi PreCondit      guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi cPreProc       guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi cPreCondit     guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi cPreConditMatch guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi cDefine        guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi cInclude       guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Type           guifg=#7daea3 ctermfg=109 gui=NONE cterm=NONE
hi StorageClass   guifg=#e78a4e ctermfg=173 gui=NONE cterm=NONE
hi Structure      guifg=#e78a4e ctermfg=173 gui=NONE cterm=NONE
hi Typedef        guifg=#7daea3 ctermfg=109 gui=NONE cterm=NONE
hi Special        guifg=#d3869b ctermfg=175 gui=NONE cterm=NONE
hi SpecialChar    guifg=#a9b665 ctermfg=143 gui=NONE cterm=NONE
hi Tag            guifg=#e78a4e ctermfg=173 gui=NONE cterm=NONE
hi Delimiter      guifg=#d4be98 ctermfg=187 gui=NONE cterm=NONE
hi Debug          guifg=#ea6962 ctermfg=167 gui=NONE cterm=NONE
hi Underlined     gui=underline cterm=underline
hi Error          guifg=#070707 guibg=#e64528 ctermfg=232 ctermbg=166 gui=bold cterm=bold
hi Todo           guifg=#070707 guibg=#f5b56a ctermfg=232 ctermbg=215 gui=bold cterm=bold

" Classic Vim :terminal ANSI palette
if !has('nvim')
  let g:terminal_ansi_colors = [
        \ '#231e1a', '#e64528', '#f5b56a', '#f07e1b',
        \ '#d0a46c', '#f28e43', '#bfafa4', '#eaeaea',
        \ '#6e625a', '#e64528', '#f5b56a', '#f07e1b',
        \ '#d0a46c', '#f28e43', '#bfafa4', '#eaeaea'
        \ ]
endif
