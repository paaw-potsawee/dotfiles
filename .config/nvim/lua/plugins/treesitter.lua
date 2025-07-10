return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	opts = {
		ensure_installed = {
			"lua",
			"javascript",
			"typescript",
			"svelte",
			"go",
			"c",
			"vim",
			"markdown",
			"markdown_inline",
		},
		highlight = {
			enable = true,
		},
		additional_vim_regex_highlighting = false,
	},
}
