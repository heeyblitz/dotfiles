require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map({ desc = "CMD enter command mode" }, ":", "n")
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
