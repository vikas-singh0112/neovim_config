-- Open a 15-line terminal at the bottom with Ctrl + `
vim.keymap.set("n", "<C-`>", "<cmd>botright 15split | terminal<cr>i", { desc = "Open bottom terminal" })
vim.keymap.set("t", "<C-`>", "<C-\\><C-n><cmd>q!<cr>", { desc = "Close bottom terminal" })
