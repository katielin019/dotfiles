return {
	-- the color scheme should be available upon starting Neovim
	{
		"zootedb0t/citruszest.nvim",
		lazy = false, -- load this during startup
		priority = 1000, -- load this before all other start plugins
		config = function()
			vim.cmd([[colorscheme citruszest]])
		end,
	},
    -- {
    --     "vimwiki/vimwiki",
    --     init = function()
    --         vim.g.vimwiki_list = {
    --             {
    --                 path = "~/whitwaltman/vimwiki/",
    --                 syntax = "markdown",
    --                 -- ext = "md"
    --             },
    --         }
    --         vim.g.vimwiki_global_ext = 0
    --     end,
    --     -- event = "BufEnter *.md", -- trigger event
    --     -- keys = { "<leader>ww", "<leader>wt" }, -- trigger keys
    -- },
    -- https://github.com/nvim-orgmode/orgmode
    --[[ {
        "nvim-orgmode/orgmode",
        event = 'VeryLazy',
        ft = { 'org' },
        config = function()
            require('orgmode').setup({
                org_agenda_files = '~/org',
                org_default_notes_file = '~/org/scratch.org',
            })
            require ('nvim-treesitter.configs').setup({
                ignore_install = { 'org' },
            })
        end,
    }, ]]
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function ()
            local configs = require("nvim-treesitter.configs")

            configs.setup({
                ensure_installed = { "c", "css", "go", "haskell", "html", "java", "javascript", "json", "lua", "php", "python", "ruby", "swift", "typescript" },
                sync_install = false,
                highlight = { enable = true },
                indent = { enable = false },
            })
        end
    },
    -- https://github.com/numToStr/Comment.nvim#configuration-optional
    {
        "numToStr/Comment.nvim",
        opts = {
            -- add any options here
            -- mappings enabled by default
        }
    },
	-- https://lazy.folke.io/spec/examples
	{
		"hrsh7th/nvim-cmp",
		-- load nvim completion on InsertEnter
		event = "InsertEnter",
		-- these dependencies will only be loaded when cmp loads
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
		},
        opts = {}
	},
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sharkdp/fd",
			"nvim-treesitter/nvim-treesitter",
		},
	},
}
