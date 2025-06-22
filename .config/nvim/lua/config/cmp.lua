-- nvim cmp (Neovim's completion engine)
local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
	snippet = {
		expand = function(args)
			require('luasnip').lsp_expand(args.body)
		end,
	},
	mapping = {
		-- Confirm completion
		['<C-y>'] = cmp.mapping.confirm({ select = false }), -- Accept without selecting
		['<C-e>'] = cmp.mapping.abort(), -- Close completion

		-- Navigation in completion menu
		['<C-k>'] = cmp.mapping.select_prev_item(), -- Up
		['<C-j>'] = cmp.mapping.select_next_item(), -- Down
		['<C-u>'] = cmp.mapping.scroll_docs(-4), -- Scroll up docs
		['<C-d>'] = cmp.mapping.scroll_docs(4), -- Scroll down docs

		-- Snippet navigation (separate from completion)
		['<C-l>'] = cmp.mapping(function()
			if luasnip.expand_or_jumpable() then
				luasnip.expand_or_jump()
			end
		end, { 'i', 's' }),
		['<C-h>'] = cmp.mapping(function()
			if luasnip.jumpable(-1) then
				luasnip.jump(-1)
			end
		end, { 'i', 's' }),

		-- Trigger completion
		['<C-Space>'] = cmp.mapping.complete(),
	},
	sources = cmp.config.sources({
		{ name = 'nvim_lsp' },
		{ name = 'luasnip' },
		{ name = 'buffer' },
		{ name = 'path' },
	}),
})
