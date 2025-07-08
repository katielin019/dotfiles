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


" MARKDOWN PREVIEW (https://github.com/iamcco/markdown-preview.nvim)
let g:mkdp_auto_start = 0
let g:mkdp_refresh_slow = 1
