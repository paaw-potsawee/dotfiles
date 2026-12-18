-- Based on kickstart-modular.nvim `lua/kickstart/plugins/tokyonight.lua`,
-- with local color tweaks and custom tabline merged in.
return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('tokyonight').setup({
      style = 'night',
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = false },
        functions = {},
      },
      -- Hint color to orange and error color bright red (local preference)
      on_colors = function(colors)
        colors.hint = colors.orange
        colors.error = '#ff0000'
      end,
    })

    vim.cmd.colorscheme('tokyonight-night')

    -- Custom tabline: "<nr>: <filename>" per tab, filename truncated to 12 chars
    vim.opt.tabline = '%!v:lua.SimpleTabLine()'
    _G.SimpleTabLine = function()
      local line = ''
      local tab_count = vim.fn.tabpagenr('$')

      for i = 1, tab_count do
        local is_current = i == vim.fn.tabpagenr()
        local hl = is_current and '%#TabLineSel#' or '%#TabLine#'

        local bufname = vim.fn.fnamemodify(
          vim.fn.bufname(vim.fn.winbufnr(vim.fn.gettabinfo(i)[1].windows[1])),
          ':t'
        )
        if #bufname > 12 then
          bufname = bufname:sub(1, 9) .. '…'
        end

        line = line .. hl .. (' %d: %s '):format(i, bufname or '[No Name]')
      end

      return line .. '%#TabLineFill#'
    end
  end,
}
