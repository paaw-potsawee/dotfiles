-- Based on kickstart-modular.nvim `lua/keymaps.lua`, with local tab/split maps merged in.
-- See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic config (built-in; no LSP is configured in this setup)
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true,
  virtual_lines = false,
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float {
        bufnr = bufnr,
        scope = 'cursor',
        focus = false,
      }
    end,
  },
}
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode with <Esc><Esc>
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Window navigation: <C-hjkl> (kickstart-modular) and sh/sk/sj/sl (local)
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', 'sh', '<C-w>h')
vim.keymap.set('n', 'sk', '<C-w>k')
vim.keymap.set('n', 'sj', '<C-w>j')
vim.keymap.set('n', 'sl', '<C-w>l')

-- Splits (local)
vim.keymap.set('n', 'ss', ':split<Return>', { desc = 'split', noremap = true, silent = true })
vim.keymap.set('n', 'sv', ':vsplit<Return>', { desc = 'split vertical', noremap = true, silent = true })

-- Tabs (local)
vim.keymap.set('n', '<leader>te', ':tabedit', { desc = 'edit tab', noremap = true, silent = true })
vim.keymap.set('n', '<Tab>', ':tabnext<Return>', { desc = 'go to next tab', noremap = true, silent = true })
vim.keymap.set('n', '<S-Tab>', ':tabprev<Return>', { desc = 'go to previous tab', noremap = true, silent = true })
vim.keymap.set('n', '<leader>tq', ':tabclose<Return>', { desc = 'close current tab', noremap = true, silent = true })
vim.keymap.set('n', '<leader>tn', ':tabnew<Return>', { desc = 'new tab', noremap = true, silent = true })
