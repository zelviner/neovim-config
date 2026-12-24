-- 代码格式化

return {
 'stevearc/conform.nvim',

 opts = {
 -- Windows 下 Mason 的 isort.cmd 会把换行参数当作命令分隔符。
 formatters = {
   isort = vim.fn.has("win32") == 1 and {
     args = { "--stdout", "--filename", "$FILENAME", "-" },
   } or nil,
 },
 formatters_by_ft = {
    lua = { "stylua" },
    -- Conform will run multiple formatters sequentially
    python = { "isort", "black" },
    -- You can customize some of the format options for the filetype (:help conform.format)
    rust = { "rustfmt", lsp_format = "fallback" },
    -- Conform will run the first available formatter
    javascript = { "prettierd", "prettier", stop_after_first = true },
    cpp = { "clang-format" }
  },

 format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_format = "fallback",
  },
 }

}
