-- Plugin modules in load order, following kickstart-modular.nvim's `lua/plugins.lua`.
-- Each module returns a lazy.nvim spec. Intentionally omitted (lightweight setup):
--   lspconfig, conform (format), blink-cmp (completion),
--   mini, gitsigns, guess-indent, todo-comments, neo-tree, lint, debug, autopairs
return {
  require('kickstart.plugins.tokyonight'),
  require('kickstart.plugins.which-key'),
  require('kickstart.plugins.telescope'),
  require('kickstart.plugins.treesitter'),
  require('kickstart.plugins.yazi'),
}
