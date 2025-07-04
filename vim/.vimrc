" GENERAL CONFIG STUFF
" (adapted from https://github.com/amix/vimrc/blob/master/vimrcs/basic.vim
" and ~/dotfiles/neovim/.config/nvim/lua/config/options.lua)
set ruler
set cmdheight=1

set ignorecase
set smartcase
set lazyredraw
set showmatch
set foldcolumn=1

syntax enable
set encoding=utf8
set smarttab
set shiftwidth=4
set softtabstop=0
set tabstop=4
set ai		" Auto indent
set si		" Smart indent
set wrap	" Wrap lines

set laststatus=2



" REQUIRED for Vimwiki (https://vkc.sh/vimwiki-101/)
set nocompatible
filetype plugin on
syntax on

call plug#begin()

" List your pligins here
Plug 'vimwiki/vimwiki'

" Reload the file or restart vim and then run:
"   :PlugInstall    - install plugins
"   :PlugUpdate     - update plugins
"   :PlugDiff       - review changes from last update
"   :PlugClean      - remove plugins no longer in the list

call plug#end()
