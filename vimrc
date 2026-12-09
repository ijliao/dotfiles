" Common settings here.

set nocompatible
set magic
syntax on
set nobackup

" enable filetype detection
filetype on
filetype plugin on
filetype indent on

set tabstop=4
set shiftwidth=4
set expandtab

set nofoldenable

if has("gui_running")
  set guifont=Inconsolata:h14:cANSI

  "set guioptions-=m " hide menu
  set guioptions-=T " hide toolbar
  "set guioptions-=L " hide left scroll bar
  set guioptions-=r " hide right scroll bar
  set guioptions-=b " hide bottom scroll bar
  "set showtabline=0 " hide tab
  set lines=999 columns=999
endif

packadd minpac

if !exists('g:loaded_minpac')
  " minpac is not available.

  " Settings for plugin-less environment.

else
  " minpac is available.
  call minpac#init()
  call minpac#add('k-takata/minpac', {'type': 'opt'})

  " Additional plugins here.
  call minpac#add('vim-airline/vim-airline')
  call minpac#add('altercation/vim-colors-solarized')
  call minpac#add('ntpeters/vim-better-whitespace')
  call minpac#add('junegunn/vim-easy-align')
  call minpac#add('nathangrigg/vim-beancount')
  call minpac#add('editorconfig/editorconfig-vim')
  call minpac#add('sheerun/vim-polyglot')

  " Plugin settings here.

  " solarized
  let g:solarized_termcolors=256

  set background=dark

  try
    colorscheme solarized
  catch
  endtry

  " white space
  let g:better_whitespace_enabled=1
  let g:strip_whitespace_on_save=1
  let g:strip_whitespace_confirm=0
  let g:strip_whitelines_at_eof=1

  " easy align
  vnoremap <silent> <Enter> :EasyAlign<Enter>

  " beancount
  augroup vimrc_beancount
    autocmd!
    autocmd FileType beancount let b:beancount_root = expand('~/beancount/main.bean')
    autocmd FileType beancount inoremap <buffer> . .<C-O>:AlignCommodity<CR>
    autocmd FileType beancount inoremap <buffer> <Tab> <c-x><c-o>
    if has('python3')
      autocmd FileType beancount ++once py3 import os, sys; p = os.path.expanduser(f'~/.local/share/beancount-venv/lib/python{sys.version_info.major}.{sys.version_info.minor}/site-packages'); os.path.isdir(p) and p not in sys.path and sys.path.insert(0, p)
    endif
  augroup END
endif
