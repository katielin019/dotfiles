-- https://www.jackfranklin.co.uk/blog/code-folding-in-vim-neovim/
-- https://github.com/jackfranklin/dotfiles/blob/master/nvim/lua/jack/folds.lua
vim.opt.foldcolumn = "0"
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.fillchars:append({ fold = " " })    -- removes trailing dots

vim.opt.foldnestmax = 3
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

local function close_all_folds()
    vim.api.nvim_exec2("%foldc!", { output = false })
end

local function open_all_folds()
    vim.api.nvim_exec2("%foldo!", { output = false })
end

vim.keymap.set("n", "<leader>zs", close_all_folds, { desc = "[s]hut all folds" })
vim.keymap.set("n", "<leader>zo", open_all_folds, { desc = "[o]pen all folds" })

-- https://neovim.io/doc/user/fold.html#fold-commands
-- jdhao.github.io/2023/06/12/neovim-json-file/
-- https://gist.github.com/lestoni/8c74da455cce3d36eb68
