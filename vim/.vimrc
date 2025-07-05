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
" set nowrap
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



" REQUIRED for Vimwiki (https://vkc.sh/vimwiki-101/)
set nocompatible
filetype plugin on
syntax on

let g:vimwiki_list = [{'path': '~/whitwaltman/vimwiki/',
			\ 'syntax': 'markdown', 'ext': 'md'}]

let g:vimwiki_folding = 'custom'
let g:markdown_folding = 1
let g:markdown_enable_folding = 1

" more vimwiki config stuff (https://ovelny.sh/blog/switching-from-joplin-to-vimwiki/)
let g:vimwiki_global_ext = 0
hi VimwikiHeader1 cterm=bold gui=bold
hi VimwikiHeader2 cterm=bold gui=bold
hi VimwikiHeader3 cterm=bold gui=bold
hi VimwikiHeader4 cterm=bold gui=bold
hi VimwikiHeader5 cterm=bold gui=bold
hi VimwikiHeader6 cterm=bold gui=bold

" PLUGIN MANAGER
call plug#begin()

	" List your pligins here
	Plug 'vimwiki/vimwiki'
    Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }
    Plug 'vim-pandoc/vim-markdownfootnotes'

	" Reload the file or restart vim and then run:
	"   :PlugInstall    - install plugins
	"   :PlugUpdate     - update plugins
	"   :PlugDiff       - review changes from last update
	"   :PlugClean      - remove plugins no longer in the list

call plug#end()

" MARKDOWN PREVIEW (https://github.com/iamcco/markdown-preview.nvim)
let g:mkdp_auto_start = 0
let g:mkdp_refresh_slow = 1

nmap <C-s> <Plug>MarkdownPreview
nmap <M-s> <Plug>MarkdownPreviewStop
