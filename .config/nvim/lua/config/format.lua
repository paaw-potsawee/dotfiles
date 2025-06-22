require("conform").setup({
	format_on_save = {
		timeout_ms = 2000,
		lsp_fallback = true,
	},
	notify_on_error = true,
	formatters = {
		prettier = {
			prepend_args = {
				"--tab-width",
				"4",
				"--use-tabs",
				"false",
			},
		},
		black = {
			prepend_args = {
				"--line-length",
				"88",
			},
		},
		clang_format = {
			prepend_args = { "--style", "{IndentWidth: 4}" },
		},
		stylua = {
			"--indent-type",
			"Spaces",
			"--indent-width",
			"4",
		},
	},
	formatters_by_ft = {
		javascript = { "prettier" },
		typescript = { "prettier" },
		python = { "black" },
		go = { "gofmt" },
		c = { "clang-format" },
		lua = { "stylua" },
		html = { "prettier" },
		css = { "prettier" },
	},
})
