-- set config for autocommands

-- auto trim trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function()
		vim.cmd([[%s/\\s\\+$//e]])
	end,
})

-- hightlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ timeout = 200 })
	end,
})

-- lsp key config
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		-- Enable omnifunc completion
		vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

		-- Create fresh options table for each mapping
		local make_opts = function(desc)
			return { buffer = ev.buf, desc = desc, noremap = true, silent = true }
		end

		-- Documentation
		vim.keymap.set("n", "K", vim.lsp.buf.hover, make_opts("[K]eep Documentation"))

		-- Navigation
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, make_opts("[G]o to [D]efinition"))
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, make_opts("[G]o to [D]eclaration"))
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, make_opts("[G]o to [I]mplementation"))
		vim.keymap.set("n", "gr", vim.lsp.buf.references, make_opts("[G]o to [R]eferences"))
		vim.keymap.set("n", "<leader>D", vim.lsp.buf.type_definition, make_opts("[D]ata Type definition"))

		-- Workspace
		vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, make_opts("[W]orkspace [A]dd folder"))
		vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, make_opts("[W]orkspace [R]emove folder"))
		vim.keymap.set("n", "<leader>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, make_opts("[W]orkspace [L]ist folders"))

		-- Code Actions
		vim.keymap.set("v", "<leader>ca", function()
			vim.lsp.buf.range_code_action()
		end, { buffer = bufnr, desc = "Code action (visual)" })
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, make_opts("[C]ode [A]ctions"))
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, make_opts("[R]e[N]ame symbol"))

		-- Formatting
		vim.keymap.set("n", "<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, make_opts("[F]ormat buffer"))

		-- Signature Help
		vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, { buffer = ev.buf, desc = "Signature [H]elp" })

		-- Diagnostics
		vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, make_opts("[D]iagnostic [P]revious"))
		vim.keymap.set("n", "]d", vim.diagnostic.goto_next, make_opts("[D]iagnostic [N]ext"))
		vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, make_opts("[E]rror float"))
		vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, make_opts("[Q]uickfix diagnostics"))
	end,
})
