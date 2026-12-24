-- 设置快捷键
local keymap = vim.keymap

-- 主键
vim.g.mapleader = " "
vim.g.maplocalleader = ";"

-- 行首 行尾
keymap.set({ "n", "v" }, "H", "^")
keymap.set({ "n", "v" }, "L", "$")

-- 保存文件
keymap.set("n", "<localleader>f", ":w<CR>")
