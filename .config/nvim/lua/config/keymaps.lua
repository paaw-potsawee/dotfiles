-- this file keep all custom key maps (not include other plugin key map)
local keymap = vim.keymap.set

-- key map
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>") -- clear hightlights on search when press esc
keymap("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- tabs
keymap("n", "<leader>te", ":tabedit", { desc = "edit tab", noremap = true, silent = true })
keymap("n", "<tab>", ":tabnext<Return>", { desc = "go to next tab", noremap = true, silent = true })
keymap("n", "<s-tab>", ":tabprev<Return>", { desc = "go to previous tab", noremap = true, silent = true })
keymap("n", "<leader>tq", ":tabclose<Return>", { desc = "close current tab", noremap = true, silent = true })
keymap("n", "<leader>tn", ":tabnew<Return>", { desc = "new tab", noremap = true, silent = true })

-- split window
keymap("n", "ss", ":split<Return>", { desc = "split", noremap = true, silent = true })
keymap("n", "sv", ":vsplit<Return>", { desc = "split verticle", noremap = true, silent = true })

-- move between window
keymap("n", "sh", "<C-w>h")
keymap("n", "sk", "<C-w>k")
keymap("n", "sj", "<C-w>j")
keymap("n", "sl", "<C-w>l")
