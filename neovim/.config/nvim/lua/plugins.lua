return {

	{
        -- the color scheme should be available upon starting Neovim
		"zootedb0t/citruszest.nvim",
		lazy = false, -- load this during startup
		priority = 1000, -- load this before all other start plugins
		config = function()
			vim.cmd([[colorscheme citruszest]])

            -- Use @markup.heading for modern Neovim/Treesitter
            local h3_color = "#00ff00"
            vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", { fg = h3_color, bold = true })

            -- Fallbacks for older plugins or standard Markdown
            vim.api.nvim_set_hl(0, "markdownH3", { fg = h3_color, bold = true })
            vim.api.nvim_set_hl(0, "htmlH3", { fg = h3_color, bold = true })
		end,
	},

    {
        "neovim/nvim-lspconfig",
        dependencies = { "williamboman/mason-lspconfig.nvim" },
        config = function()
            -- Modern way: use the built-in vim.lsp.config pattern
            local lsp = require('lspconfig')

            -- Set up servers
            -- lsp.svelte.setup({})
            -- lsp.sourcekit.setup({})

            -- To use the brand new 0.11 style 'vim.lsp.config'
            vim.lsp.config('svelte', { cmd = { 'svelteserver', '--stdio' } })
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function ()
            local configs = require("nvim-treesitter.configs")
            configs.setup({
                ensure_installed = {
                    "c", "cpp", "css", "go", "haskell", "html",
                    "java", "javascript", "json", "lua",
                    "markdown", "markdown_inline", "php", "python", 
                    "ruby", "svelte", "swift", "typescript"
                },
                sync_install = false,
                highlight = { enable = true },
                indent = { enable = false },
            })
        end
    },

    {
        -- https://github.com/numToStr/Comment.nvim#configuration-optional
        "numToStr/Comment.nvim",
        opts = {
            -- add any options here
            -- mappings enabled by default
        }
    },

	{
        -- https://lazy.folke.io/spec/examples
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",  -- load nvim completion on InsertEnter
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

    {
        -- For enhanced TS support with Svelte
        "williamboman/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            table.insert(opts.ensure_installed, 'svelte-language-server')
        end,
    },

}
