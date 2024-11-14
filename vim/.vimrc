" Disable compatibility with vi which can cause unexpected issues.
set nocompatible

" Enable type file detection. Vim will be able to try to detect the type of file in use.
filetype on

" Enable filetype plugins
filetype plugin on
filetype indent on

" Turn syntax highlighting on.
syntax enable 

" Always show current position
set ruler

" Add numbers to each line on the left-hand side.
set number

" Highlight cursor line underneath the cursor horizontally.
set cursorline

set ai "Auto indent
set si "Smart indent
set wrap "Wrap lines

" Set the commands to save in history default number is 20.
set history=500
