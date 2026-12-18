-- Based on kickstart-modular.nvim `lua/kickstart/plugins/telescope.lua`, merged with
-- the previous local Telescope config (ivy theme, hidden files, <leader>f* maps).
-- Dropped: telescope-ui-select and the LspAttach LSP-picker block (no LSP configured).
return {
  'nvim-telescope/telescope.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  },
  config = function()
    require('telescope').setup({
      defaults = {
        wrap_results = true,
      },
      pickers = {
        find_files = {
          theme = 'ivy',
          previewer = false, -- faster navigation
          hidden = false,
          no_ignore = false,
        },
        live_grep = {
          theme = 'ivy',
          additional_args = function()
            return { '--hidden' }
          end,
          disable_coordinates = true,
          only_sort_text = true,
        },
        buffers = {
          theme = 'ivy',
          sort_lastused = true,
          ignore_current_buffer = true,
          previewer = false,
        },
        git_status = {
          theme = 'ivy',
          layout_config = {
            height = 0.99,
            preview_width = 0.6,
          },
        },
      },
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = 'smart_case',
        },
      },
    })

    -- Load the fzf extension for better performance
    pcall(require('telescope').load_extension, 'fzf')

    local builtin = require('telescope.builtin')
    local keymap = vim.keymap.set

    keymap('n', '<leader>ff', builtin.find_files, { desc = 'Find files (no preview)' })
    keymap('n', '<leader>fs', function()
      builtin.grep_string({
        search = vim.fn.expand('<cword>'),
        use_regex = true,
        additional_args = { '--hidden' },
      })
    end, { desc = 'Search for word under cursor' })
    keymap('n', '<leader>fh', builtin.help_tags, { desc = 'Search help tags' })
    keymap('n', '<leader>fg', function()
      builtin.live_grep({
        additional_args = { '--hidden' },
        prompt_title = 'Live Grep (with hidden files)',
      })
    end, { desc = 'Live grep in files (includes hidden)' })
    keymap('n', '<leader>fb', builtin.buffers, { desc = 'Search open buffers' })
    keymap('n', '<leader>fd', function()
      builtin.find_files({ cwd = vim.fn.stdpath('config') })
    end, { desc = 'Search in nvim config' })
    keymap('n', '<leader>fr', builtin.oldfiles, { desc = 'Search recently opened files' })

    -- Git pickers (built-in, no git plugin required)
    keymap('n', '<leader>gs', builtin.git_status, { desc = 'Git status' })
    keymap('n', '<leader>gb', builtin.git_branches, { desc = 'Git branches' })
    keymap('n', '<leader>gc', builtin.git_commits, { desc = 'Git commits (project-wide)' })
    keymap('n', '<leader>gC', builtin.git_bcommits, { desc = 'Git commits (current file)' })
  end,
}
