local opt = vim.opt

-- 行号
opt.number = true                 -- 显示行号
opt.relativenumber = true         -- 显示相对行号
opt.cursorline = true             -- 高亮当前行

-- 缩进设置为4
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 0

-- 热加载文件
opt.autoread = true


-- 分屏
opt.splitbelow = true -- 在下方分屏
opt.splitright = true -- 在右侧分屏

-- 查找
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false   -- 查找结束后不显示

-- 禁用模式显示
opt.showmode = false

-- 系统剪切板
opt.clipboard:append("unnamedplus")

-- 字母加减
opt.nrformats = "bin,hex,alpha"

-- 外观
opt.termguicolors = true
opt.signcolumn = "yes"
