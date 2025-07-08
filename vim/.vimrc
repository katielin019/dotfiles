source ~/.vim/mappings.vim
source ~/.vim/plugins.vim
source ~/.vim/plugin_settings.vim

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
set foldmethod=syntax
syntax enable
filetype on
filetype indent on

set encoding=utf8
set shiftwidth=4
set softtabstop=0
set tabstop=4
set smarttab
set wrap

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

