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
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                svelte = {},
            },
        },
        config = function()
            local lspconfig = require('lspconfig')
            lspconfig.sourcekit.setup {}
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function ()
            local configs = require("nvim-treesitter.configs")

            configs.setup({
                ensure_installed = { "c", "css", "go", "haskell", "html", "java", "javascript", "json", "lua", "php", "python", "ruby", "svelte", "swift", "typescript" },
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
    -- For enhanced TS support with Svelte
    {
        "williamboman/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            table.insert(opts.ensure_installed, 'svelte-language-server')
        end,
    },
}
