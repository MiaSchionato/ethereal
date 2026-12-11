" *****************
" Ethereal theme 
" *****************
if has('termguicolors') 
  set termguicolors 
endif 
set background=dark 
 
hi clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'ethereal'
 
" Palette 
let s:bg           = '#060B1E' 
let s:bg_1         = '#0c1229' " emacs bg-1 (statusline / subtle surface) 
let s:popup_bg     = '#0c1330' " emacs popup-bg 
let s:hover        = '#252e56' " wezterm selection / emacs hover / fish selection 
let s:selection    = '#264f78' " nvim blue0 / emacs selection-text 
let s:selection_bg = '#1e3a5f' " nvim blue7 / emacs selection 
let s:border       = '#353f64' " emacs border / faint 
let s:fg           = '#ffcead' " main foreground 
let s:comment      = '#6d7db6' " muted blue-grey 
let s:blue         = '#7d82d9' " accent / functions / links 
let s:bright_blue  = '#c2c4f0' 
let s:cyan         = '#a3bfd1' " variables / preproc 
let s:green        = '#92a593' " strings / success 
let s:yellow       = '#E9BB4F' " types / warnings 
let s:orange       = '#F99957' " constants / numbers / matches 
let s:pink         = '#faaaa9' " operators / bright red 
let s:purple       = '#c89dc1' " keywords / builtins / magenta 
let s:magenta2     = '#8e93de' " nvim identifiers / functions 
let s:red          = '#ED5B5A' " errors / tags 
let s:special_char = '#f7dc9c' " bright yellow / special chars 
let s:diff_add     = '#29323b'
let s:diff_delete  = '#2b121b' " dark wine-red bg (readable with pink/peach fg)
let s:error_bg     = '#2b121b'
let s:diff_change  = '#0a1228'
 
function! s:hi(group, fg, bg, attr) 
  let l:cmd = 'highlight ' . a:group 
  if !empty(a:fg)   | let l:cmd .= ' guifg=' . a:fg | endif 
  if !empty(a:bg)   | let l:cmd .= ' guibg=' . a:bg | endif 
  if !empty(a:attr) | let l:cmd .= ' gui=' . a:attr . ' cterm=' . a:attr | endif 
  execute l:cmd 
endfunction 
 
" UI 
call s:hi('Normal',       s:fg,          s:bg,           'NONE') 
call s:hi('EndOfBuffer',  s:bg,          s:bg,           'NONE') 
call s:hi('NonText',      s:comment,     '',             'NONE') 
call s:hi('SpecialKey',   s:comment,     '',             'NONE') 
call s:hi('Cursor',       s:bg,          s:fg,           'NONE') 
call s:hi('CursorLine',   '',            s:hover,        'NONE') 
call s:hi('CursorColumn', '',            s:bg_1,         'NONE') 
call s:hi('ColorColumn',  '',            s:bg_1,         'NONE') 
call s:hi('LineNr',       s:border,      s:bg,           'NONE') 
call s:hi('CursorLineNr', s:orange,      s:bg,           'bold') 
call s:hi('SignColumn',   s:comment,     s:bg,           'NONE') 
call s:hi('FoldColumn',   s:comment,     s:bg,           'NONE') 
call s:hi('Folded',       s:blue,        s:bg_1,         'italic') 
call s:hi('VertSplit',    s:border,      s:bg,           'NONE') 
call s:hi('Visual',       '',            s:selection,    'NONE') 
call s:hi('VisualNOS',    '',            s:selection_bg, 'NONE') 
call s:hi('Search',       s:fg,          s:selection,    'bold') 
call s:hi('IncSearch',    s:bg,          s:yellow,       'bold') 
call s:hi('MatchParen',   s:orange,      '',             'bold') 
call s:hi('StatusLine',   s:fg,          s:bg_1,         'NONE') 
call s:hi('StatusLineNC', s:comment,     s:bg,           'NONE') 
call s:hi('TabLine',      s:comment,     s:bg,           'NONE') 
call s:hi('TabLineFill',  s:bg,          s:bg,           'NONE') 
call s:hi('TabLineSel',   s:bg,          s:blue,         'bold') 
call s:hi('Pmenu',        s:fg,          s:bg_1,       'NONE')
call s:hi('PmenuSel',     s:orange,      s:hover,      'bold')
call s:hi('PmenuSbar',    s:bg_1,        s:bg_1,       'NONE')
call s:hi('PmenuThumb',   s:bg_1,        s:bg_1,       'NONE')
call s:hi('NormalFloat',  s:fg,          s:bg,         'NONE')
call s:hi('FloatBorder',  s:blue,        s:bg,         'NONE')
call s:hi('WildMenu',     s:fg,          s:hover,        'bold') 
call s:hi('Directory',    s:blue,        '',             'bold') 
call s:hi('Title',        s:blue,        '',             'bold') 
call s:hi('Question',     s:blue,        '',             'bold') 
call s:hi('MoreMsg',      s:blue,        '',             'bold') 
call s:hi('ModeMsg',      s:orange,      '',             'bold') 
call s:hi('WarningMsg',   s:yellow,      '',             'bold') 
call s:hi('ErrorMsg',     s:pink,        s:error_bg,     'bold')
call s:hi('DiffAdd',      '',            s:diff_add,     'NONE')
call s:hi('DiffDelete',   s:pink,        s:diff_delete,  'NONE')
call s:hi('DiffChange',   '',            s:diff_change,  'NONE') 
call s:hi('DiffText',     '',            s:selection_bg, 'NONE') 
 
" Syntax 
call s:hi('Comment',      s:comment,      '', 'italic') 
call s:hi('Constant',     s:orange,       '', 'NONE') 
call s:hi('String',       s:green,        '', 'NONE') 
call s:hi('Character',    s:green,        '', 'NONE') 
call s:hi('Number',       s:orange,       '', 'NONE') 
call s:hi('Boolean',      s:orange,       '', 'NONE') 
call s:hi('Float',        s:orange,       '', 'NONE') 
call s:hi('Identifier',   s:cyan,         '', 'NONE') 
call s:hi('Function',     s:blue,         '', 'bold') 
call s:hi('Statement',    s:blue,         '', 'bold') 
call s:hi('Conditional',  s:purple,       '', 'NONE') 
call s:hi('Repeat',       s:purple,       '', 'NONE') 
call s:hi('Label',        s:yellow,       '', 'NONE') 
call s:hi('Operator',     s:pink,         '', 'NONE') 
call s:hi('Keyword',      s:purple,       '', 'bold') 
call s:hi('Exception',    s:magenta2,     '', 'NONE') 
call s:hi('PreProc',      s:cyan,         '', 'NONE') 
call s:hi('Include',      s:blue,         '', 'NONE') 
call s:hi('Define',       s:purple,       '', 'NONE') 
call s:hi('Macro',        s:cyan,         '', 'NONE') 
call s:hi('PreCondit',    s:cyan,         '', 'NONE') 
call s:hi('Type',         s:yellow,       '', 'bold') 
call s:hi('StorageClass', s:yellow,       '', 'NONE') 
call s:hi('Structure',    s:yellow,       '', 'NONE') 
call s:hi('Typedef',      s:yellow,       '', 'NONE') 
call s:hi('Special',      s:cyan,         '', 'NONE') 
call s:hi('SpecialChar',  s:special_char, '', 'NONE') 
call s:hi('Tag',          s:red,          '', 'NONE') 
call s:hi('Delimiter',    s:comment,      '', 'NONE') 
call s:hi('Debug',        s:red,          '', 'NONE') 
call s:hi('Underlined',   s:blue,         '', 'underline') 
call s:hi('Ignore',       s:comment,      '', 'NONE') 
call s:hi('Error',        s:pink,         s:error_bg, 'bold')
call s:hi('Todo',         s:bg,           s:yellow, 'bold') 
