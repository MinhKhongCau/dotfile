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
vim.keymap.set("n", "<S-Up>", ":m .-2<CR>==", { desc = "Move line up" })

-- Insert mode
vim.keymap.set("i", "<S-Down>", "<Esc>:m .+1<CR>==gi", { desc = "Move line down" })
vim.keymap.set("i", "<S-Up>", "<Esc>:m .-2<CR>==gi", { desc = "Move line up" })

-- Visual mode (di chuyển cả khối dòng đang bôi đen)
vim.keymap.set("v", "<S-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<S-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
