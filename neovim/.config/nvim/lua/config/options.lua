-- Hint: use `:h <option>` for more info
-- disable netrw (nvim-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Tabs
vim.opt.tabstop = 4				-- Number of spaces a tab represents
vim.opt.softtabstop = 0         -- Number of columns for a tab (?)
vim.opt.expandtab = true		-- Convert tabs to spaces
vim.opt.shiftwidth = 4			-- Number of spaces for each indentation

vim.opt.smartindent = true      -- https://www.reddit.com/r/neovim/comments/101kqds/how_have_you_configured_indentation/
vim.opt.cindent = true          -- https://www.reddit.com/r/neovim/comments/1422uip/getting_ruby_indenting_working_with_lsp/

-- UI config
vim.opt.number = true			-- Enable line numbers
vim.opt.relativenumber = true	-- Enable relative line numbers
vim.opt.cursorline = true       -- Highlight the current line
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.showmode = true
vim.opt.termguicolors = true    -- Enable 24-bit RGB colors


-- Search
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Set proper filetypes
vim.filetype.add({
    extension = {
        html = "html",
        p8 = "lua",     -- Treats .p8 files as Lua for syntax highlighting
    },
})
