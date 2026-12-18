-- Basic autocommands (local set; no LspAttach block since no LSP is configured)

-- Auto trim trailing whitespace on save
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*',
  callback = function()
    vim.cmd([[%s/\\s\\+$//e]])
  end,
})

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd('TextYankPost', {
  pattern = '*',
  callback = function()
    vim.hl.on_yank({ timeout = 200 })
  end,
})

-- Wrap long lines in Telescope previewer
vim.cmd('autocmd User TelescopePreviewerLoaded setlocal wrap')
