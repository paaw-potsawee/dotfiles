-- Telescope Configuration
require("telescope").setup({
	defaults = {
		wrap_results = true,
	},
	pickers = {
		find_files = {
			theme = "ivy", -- Use the ivy theme for file search
			previewer = false, -- Disable preview for file search (faster navigation)
			hidden = false,
			no_ignore = false,
		},
		live_grep = {
			theme = "ivy", -- Use the ivy theme for live grep
			additional_args = function()
				return { "--hidden" }
			end, -- Include hidden files in grep
			disable_coordinates = true, -- Don't show line numbers in preview
			only_sort_text = true, -- Better performance for large projects
		},
		buffers = {
			theme = "ivy", -- Use the ivy theme for buffer search
			sort_lastused = true, -- Sort by most recently used buffers first
			ignore_current_buffer = true, -- Don't show current buffer in list
			previewer = false, -- Disable preview for buffers (faster navigation)
		},
		git_status = {
			theme = "ivy",
			layout_config = {
				height = 0.99,
				preview_width = 0.6,
			},
		},
	},
	extensions = {
		fzf = {
			fuzzy = true, -- Enable fuzzy matching
			override_generic_sorter = true, -- Use fzf for all sorting
			override_file_sorter = true, -- Use fzf for file sorting
			case_mode = "smart_case", -- Smart case sensitivity (case insensitive unless uppercase)
		},
	},
})

-- Load the fzf extension for better performance
require("telescope").load_extension("fzf")

-- Key mappings with descriptions
local keymap = vim.keymap.set

-- File search (no preview)
keymap("n", "<leader>ff", require("telescope.builtin").find_files, {
	desc = "Find files (no preview)",
})

-- Search for string under cursor
keymap("n", "<leader>fs", function()
	require("telescope.builtin").grep_string({
		search = vim.fn.expand("<cword>"), -- Use word under cursor
		use_regex = true, -- Treat as regex
		additional_args = { "--hidden" }, -- Include hidden files
	})
end, {
	desc = "Search for word under cursor",
})

-- Help tags search
keymap("n", "<leader>fh", require("telescope.builtin").help_tags, {
	desc = "Search help tags",
})

-- Live grep (fixed version)
keymap("n", "<leader>fg", function()
	require("telescope.builtin").live_grep({
		additional_args = { "--hidden" }, -- Include hidden files
		prompt_title = "Live Grep (with hidden files)",
	})
end, {
	desc = "Live grep in files (includes hidden)",
})

-- Buffer search
keymap("n", "<leader>fb", require("telescope.builtin").buffers, {
	desc = "Search open buffers",
})

-- LSP references
keymap("n", "<leader>flr", require("telescope.builtin").lsp_references, {
	desc = "Find references (LSP)",
})

-- LSP definitions
keymap("n", "<leader>fld", require("telescope.builtin").lsp_definitions, {
	desc = "Find definitions (LSP)",
})

-- Search in specific directory
keymap("n", "<leader>fd", function()
	require("telescope.builtin").find_files({ cwd = "~/.config/nvim" })
end, { desc = "Search in nvim config" })

-- Search recent files
keymap("n", "<leader>fr", require("telescope.builtin").oldfiles, {
	desc = "Search recently opened files",
})

-- ### git keymap ---
keymap("n", "<leader>gs", require("telescope.builtin").git_status, {
	desc = "Git status",
})
keymap("n", "<leader>gb", require("telescope.builtin").git_branches, {
	desc = "Git branches",
})
keymap("n", "<leader>gc", require("telescope.builtin").git_commits, {
	desc = "Git commits (project-wide)",
})
keymap("n", "<leader>gC", require("telescope.builtin").git_bcommits, {
	desc = "Git commits (current file)",
})
