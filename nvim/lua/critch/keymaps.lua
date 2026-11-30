local map = vim.keymap.set

-- <leader>pv (file explorer) lives in plugins/oil.lua
map("n", "<leader>pn", "<cmd>noh<cr>", { desc = "Clear search highlight" })

-- move between splits with Ctrl + hjkl
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- diagnostics
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
