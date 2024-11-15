return {
	-- the colorscheme should be available upon starting Neovim
	{
		"zootedb0t/citruszest.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd([[colorscheme citruszest]])
		end,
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
		config = function()
			-- ...
		end,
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
