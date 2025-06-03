-- 需要手动安装一下 Mason 插件
-- :MasonInstall goimports golangci-lint delve

local Go = {}

Go.name = "gopls"

Go.opts = {
  cmd = { "gopls" },

  filetypes = {
    "go",
    "gomod",
  },

  -- root_dir = require("lspconfig").util.root_pattern(
  --   "go.work",
  --   "go.mod",
  --   ".git"
  -- ),

  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        shadow = true,
        nilness = true,
        unusedwrite = true,
      },

      staticcheck = true,
      gofumpt = true, -- 使用更严格的格式化工具 gofumpt
      usePlaceholders = true, -- 补全时自动带上占位参数
      completeUnimported = true, -- 自动导入未导入的包
     },
  },
}

return Go
