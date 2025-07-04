" GENERAL CONFIG STUFF
" (adapted from https://github.com/amix/vimrc/blob/master/vimrcs/basic.vim
" and ~/dotfiles/neovim/.config/nvim/lua/config/options.lua; also
" https://www.freecodecamp.org/news/vimrc-configuration-guide-customize-your-vim-editor/)

colorscheme darkblue

set ruler
set number
set relativenumber
set cursorline
set showmode

set cmdheight=1
set laststatus=2
syntax enable
filetype on
filetype indent on

set encoding=utf8
set shiftwidth=4
set softtabstop=0
set tabstop=4
set smarttab
set nowrap

set ai		" Auto indent
set si		" Smart indent
set ignorecase
set smartcase
set showmatch
set hlsearch

set nobackup
set lazyredraw
set history=1000
set wildmenu		" Enable auto completion menu after pressing TAB
set wildmode=list:longest
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx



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
