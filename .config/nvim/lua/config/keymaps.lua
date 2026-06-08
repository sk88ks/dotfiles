local map = vim.keymap.set

map({ "n", "v" }, "j", "gj", { desc = "Move down by display line" })
map({ "n", "v" }, "k", "gk", { desc = "Move up by display line" })

map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Previous search result centered" })
map("n", "*", "*zzzv", { desc = "Search word forward centered" })
map("n", "#", "#zzzv", { desc = "Search word backward centered" })
map("n", "g*", "g*zzzv", { desc = "Search partial word forward centered" })
map("n", "g#", "g#zzzv", { desc = "Search partial word backward centered" })

map("i", "jj", "<Esc>", { silent = true, desc = "Exit insert mode" })
map("v", "<C-j>", "<Esc>", { silent = true, desc = "Exit visual mode" })
map({ "n", "v" }, "<Tab>", "%", { desc = "Jump to matching pair" })

map("n", "<leader>h", "^", { desc = "Line first non-blank" })
map("n", "<leader>l", "$", { desc = "Line end" })
map("v", "v", "$h", { desc = "Select to line end" })

map("n", "<leader>tt", "<cmd>terminal<CR>", { silent = true, desc = "Terminal" })
map("n", "<leader>ts", "<cmd>split | terminal<CR>", { silent = true, desc = "Split terminal" })
map("n", "<leader>tv", "<cmd>vsplit | terminal<CR>", { silent = true, desc = "Vsplit terminal" })
map("t", "<C-[>", "<C-\\><C-n>", { silent = true, desc = "Terminal normal mode" })
map("t", "<C-q>", "<C-\\><C-n><cmd>q<CR>", { silent = true, desc = "Close terminal" })

map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics loclist" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })

vim.api.nvim_create_user_command("W", "write", {})
