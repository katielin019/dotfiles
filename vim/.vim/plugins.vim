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
