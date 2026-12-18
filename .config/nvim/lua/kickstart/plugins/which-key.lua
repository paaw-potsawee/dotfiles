-- Based on kickstart-modular.nvim `lua/kickstart/plugins/which-key.lua`.
-- Groups trimmed to what this config actually uses (no LSP `gr`, no gitsigns `<leader>h`).
return {
  'folke/which-key.nvim',
  event = 'VimEnter',
  config = function()
    require('which-key').setup({
      delay = 0,
      icons = { mappings = vim.g.have_nerd_font },
      spec = {
        { '<leader>f', group = '[F]ind/Search', mode = { 'n', 'v' } },
        { '<leader>g', group = '[G]it', mode = { 'n', 'v' } },
        { '<leader>t', group = '[T]abs', mode = { 'n' } },
        { '<leader>c', group = '[C]ode/Yazi', mode = { 'n', 'v' } },
      },
    })
  end,
}
