local map = vim.keymap.set

vim.keymap.del({ "n", "i", "v" }, "<M-j>")
vim.keymap.del({ "n", "i", "v" }, "<M-k>")

map("n", "<M-J>", ":m .+1<CR>==", { desc = "Move Down" })
map("n", "<M-K>", ":m .-2<CR>==", { desc = "Move Up" })

map("i", "<M-J>", "<Esc>:m .+1<CR>==gi", { desc = "Move Down" })
map("i", "<M-K>", "<Esc>:m .-2<CR>==gi", { desc = "Move Up" })

map("v", "<M-J>", ":m '>+1<CR>gv=gv", { desc = "Move Down" })
map("v", "<M-K>", ":m '<-2<CR>gv=gv", { desc = "Move Up" })
