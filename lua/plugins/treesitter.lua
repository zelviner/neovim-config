return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
  },

  build = ':TSUpdate', -- 安装后自动更新 parser
  event = { "BufReadPost", "BufNewFile" }, -- 延迟加载以提高启动性能

  config = function()
    require("nvim-treesitter.configs").setup({
      -- 自动安装 parser
      auto_install = true,

      -- 要安装的语言
      ensure_installed = {
        "go", "lua", "vim", "bash", "json", "markdown", "yaml",
        "toml", "html", "css", "javascript", "typescript"
      },

      -- 开启高亮
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },

      -- 增强缩进（注意：go 缩进可选）
      indent = {
        enable = true,
      },

      -- 文本对象支持（如函数、类等选择）
      textobjects = {
        select = {
          enable = true,
          lookahead = true, -- 自动跳到下一个匹配对象

          keymaps = {
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
          },
        },
      },
    })
  end,
}
