return {
	{ "williamboman/mason.nvim", config = true },
	{ "williamboman/mason-lspconfig.nvim" },
	{ "neovim/nvim-lspconfig" },
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
		},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		opts = {
			ensure_installed = { "lua", "javascript", "typescript", "svelte" },
			highlight = { enable = true },
		},
	},
	{ "stevearc/conform.nvim" },

	-- Lightweight theme, choose below
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {}, -- optional: pass theme config here
	},

	-- show key helper
	{
		"folke/which-key.nvim",
		config = function()
			require("which-key").setup()
		end,
	},

	-- telescope
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
	},

	-- import
	{ import = "plugins.yazi" },
}
