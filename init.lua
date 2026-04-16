require("options")
require("config.lazy")

-- Yank to system clipboard
vim.keymap.set({"n", "v"}, "y", [["+y]], { desc = "Yank to system clipboard" })
vim.keymap.set("n", "Y", [["+Y]], { desc = "Yank line to system clipboard" })

-- Paste from system clipboard
vim.keymap.set({"n", "v"}, "p", [["+p]], { desc = "Paste from system clipboard" })

