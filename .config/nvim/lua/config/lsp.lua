local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local on_attach = function(_, bufnr)
	local opts = { buffer = bufnr }
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
	vim.keymap.set("n", "<leader>e", function()
		vim.diagnostic.open_float({ border = "rounded" })
	end, { desc = "show diagnostics" })
end

-- TypeScript & JavaScript via tsserver
lspconfig.ts_ls.setup({
	capabilities = capabilities,
	filetypes = {
		"javascript",
		"javascriptreact",
		"javascript.jsx",
		"typescript",
		"typescriptreact",
		"typescript.tsx",
	},
	cmd = { "typescript-language-server", "--stdio" },
	root_dir = lspconfig.util.root_pattern("package.json", "tsconfig.json", ".git"),
	on_attach = on_attach,
})

-- Python
lspconfig.pyright.setup({
	cmd = { "pyright-langserver", "--stdio" },
	capabilities = capabilities,
	on_attach = on_attach,
})

-- Go
lspconfig.gopls.setup({
	capabilities = capabilities,
	on_attach = on_attach,
})

-- C/C++
lspconfig.clangd.setup({
	capabilities = capabilities,
	on_attach = on_attach,
})

-- JSON
lspconfig.jsonls.setup({
	capabilities = capabilities,
	on_attach = on_attach,
})

-- HTML
lspconfig.html.setup({
	capabilities = capabilities,
	on_attach = on_attach,
})

-- CSS
lspconfig.cssls.setup({
	capabilities = capabilities,
	on_attach = on_attach,
})

-- Bash
lspconfig.bashls.setup({
	capabilities = capabilities,
	on_attach = on_attach,
})

-- Lua
lspconfig.lua_ls.setup({
	capabilities = capabilities,
	on_attach = on_attach,
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = { enable = false },
		},
	},
})
