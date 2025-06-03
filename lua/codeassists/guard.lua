return {
  "nvimdev/guard.nvim",
  dependencies = { "nvimdev/guard-collection" },

  event = "VeryLazy",

  config = function()
    local ft = require("guard.filetype")

    ft("c"):fmt("clang-format")
    ft("go"):fmt("gofumpt"):append("goimports")
    -- ft("typescript,javascript,typescriptreact"):fmt("prettier")
    ft("lua"):fmt("stylua")
    -- ft("zig"):fmt("zigfmt")
    -- ft("json"):fmt("jq")
    -- ft("sh"):fmt("shfmt")
    -- ft("rust"):fmt("rustfmt")
    -- ft("python"):fmt("black"):append("isort")
    --
    --
    --

    vim.g.guard_config = {
      fmt_on_save = false,
      lsp_as_default_formatter = true,
    }
  end,
}
