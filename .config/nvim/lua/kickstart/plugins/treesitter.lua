-- Based on kickstart-modular.nvim `lua/kickstart/plugins/treesitter.lua`
-- (nvim-treesitter `main` branch API, Neovim 0.11+), ported from vim.pack to lazy.nvim.
-- Parsers = upstream basics + previous local list (javascript, typescript, svelte, go).
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  build = ':TSUpdate',
  lazy = false,
  config = function()
    local parsers = {
      'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline',
      'query', 'vim', 'vimdoc',
      -- previous local additions (+ parsers for the previous LSP/formatter stack,
      -- pre-installed so opening such files shows no install messages at startup)
      'javascript', 'typescript', 'tsx', 'svelte', 'go',
      'python', 'json', 'yaml', 'css', 'cpp',
    }
    require('nvim-treesitter').install(parsers)

    ---@param buf integer
    ---@param language string
    local function treesitter_try_attach(buf, language)
      if not vim.api.nvim_buf_is_valid(buf) then return end
      if not vim.treesitter.language.add(language) then return end

      vim.treesitter.start(buf, language)

      local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil
      if has_indent_query then
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    local available_parsers = require('nvim-treesitter').get_available()
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        local buf, filetype = args.buf, args.match

        local language = vim.treesitter.language.get_lang(filetype)
        if not language then return end

        local installed_parsers = require('nvim-treesitter').get_installed('parsers')

        if vim.tbl_contains(installed_parsers, language) then
          treesitter_try_attach(buf, language)
        elseif vim.tbl_contains(available_parsers, language) then
          require('nvim-treesitter').install(language):await(function()
            treesitter_try_attach(buf, language)
          end)
        else
          treesitter_try_attach(buf, language)
        end
      end,
    })
  end,
}
