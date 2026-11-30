-- press [:source $MYVIMRC] for reload config
-- scroll using [ctrl + (u - d)(y - e)(f - b)]

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

------------------------ Move cursor ------------------------
-- Visual mode
vim.keymap.set("v", "<C-h>", "b", { desc = "Move to previous word" })
vim.keymap.set("v", "<C-l>", "w", { desc = "Move to next word" })

-- Insert mode
vim.keymap.set("i", "<C-h>", "<C-o>b", { desc = "Move to previous word" })
vim.keymap.set("i", "<C-l>", "<C-o>w", { desc = "Move to next word" })

----------------------- Scroll config ------------------------
-- Normal mode
vim.keymap.set("n", "<C-j>", "<C-e>", { desc = "Scroll oneline to down" })
vim.keymap.set("n", "<C-k>", "<C-y>", { desc = "Scroll oneline to up" })

----------------------- Move line config ------------------------
-- Normal mode
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })

-- Insert mode
vim.keymap.set("i", "<A-Down>", "<Esc>:m .+1<CR>==gi", { desc = "Move line down" })
vim.keymap.set("i", "<A-Up>", "<Esc>:m .-2<CR>==gi", { desc = "Move line up" })

-- Visual mode (di chuyển cả khối dòng đang bôi đen)
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

----------------------- Delete config ------------------------
vim.keymap.set("i", "<C-Del>", "<C-o>dw", { desc = "Delete previous word by insert mode" })

----------------------- Reundo config ------------------------
vim.keymap.set("n", "U", "<C-r>", { desc = "Reundo using Shilf + u" })
