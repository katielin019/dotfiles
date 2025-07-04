-- [1]: https://lazy.folke.io/installation
-- [2]: https://martinlwx.github.io/en/config-neovim-from-scratch/

require("config.lazy")
require("config.options")
require("config.remap")
require("config.fold")

-- vim.cmd([[
-- set runtimepath^=~/.vim runtimepath+=~/.vim/after
-- let &packpath = &runtimepath
-- source ~/.vimrc
-- ]])
