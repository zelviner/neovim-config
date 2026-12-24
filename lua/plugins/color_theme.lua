-- 颜色主题插件

local catppuccin = {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,

	opts = {
		flavour = "frappe",
		transparent_background = true,
		blink_cmp = {
			style = "bordered",
		},
	},

	config = function(_, opts)
		require("catppuccin").setup(opts)
		vim.cmd("colorscheme catppuccin")
	end,
}

local melange = {
	"savq/melange-nvim",

	config = function()
		vim.cmd("colorscheme melange")
	end,
}

return melange
