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

-- TypeScript & JavaScript via ts_ls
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

lspconfig.svelte.setup({
	capabilities = capabilities,
	on_attach = on_attach,
	filetypes = {
		"svelte",
	},
})

-- Add Lua LSP to the list
local servers = {
	"pyright",
	"gopls",
	"clangd",
	"jsonls",
	"html",
	"cssls",
	"bashls",
	"lua_ls",
	"svelte",
}

-- Setup all servers
for _, lsp in ipairs(servers) do
	local config = {
		capabilities = capabilities,
		on_attach = on_attach,
	}

	-- Special config for Lua
	if lsp == "lua_ls" then
		config.settings = {
			Lua = {
				runtime = { version = "LuaJIT" },
				diagnostics = {
					globals = { "vim" }, -- prevent 'vim' undefined warning
				},
				workspace = {
					library = vim.api.nvim_get_runtime_file("", true),
					checkThirdParty = false,
				},
				telemetry = { enable = false },
			},
		}
	end

	lspconfig[lsp].setup(config)
end
