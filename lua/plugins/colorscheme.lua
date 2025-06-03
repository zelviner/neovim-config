-- colorscheme 主题颜色 
return {
  "olimorris/onedarkpro.nvim",

  priority = 1000, -- 确保在其他插件加载前加载颜色主题

  config = function()
    require("onedarkpro").setup({
      colors = {}, -- 可自定义颜色
      options = {
        transparency = false, -- 是否透明背景
        terminal_colors = false, -- 终端颜色适配
        highlight_inactive_windows = false,
      }
    })
    vim.cmd("colorscheme onedark") -- 可选: onedark / onelight / onedark_vivid / onedark_dark
  end
}
