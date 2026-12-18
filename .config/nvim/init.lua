-- Based on kickstart-modular.nvim (https://github.com/dam9000/kickstart-modular.nvim),
-- adapted to lazy.nvim instead of vim.pack, and stripped of LSP / completion / formatting.
-- Kept: tokyonight theme, Telescope search, treesitter, which-key, Yazi.

-- [[ Setting options ]]
require('options')

-- [[ Basic Keymaps ]]
require('keymaps')

-- [[ Set up lazy.nvim and install plugins ]]
require('config.lazy')

-- [[ Basic Autocommands ]]
require('autocmds')
