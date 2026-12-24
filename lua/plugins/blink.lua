-- blink 代码补全插件
return {
	"saghen/blink.cmp",
	version = "1.*", -- 自动下载一些资源
	dependencies = {
		"rafamadriz/friendly-snippets", -- 代码模板
	},

	event = "VeryLazy",

	opts = {
		completion = {
			documentation = {
				auto_show = true,
			},
		},

		keymap = {
			preset = "enter",
		},

		sources = {
			default = { "path", "snippets", "buffer", "lsp" },
		},

		cmdline = {
			sources = function()
				local cmd_type = vim.fn.getcmdtype() -- : 或者 /
				if cmd_type == "/" then
					return { "buffer" }
				end
				if cmd_type == ":" then
					return { "cmdline" }
				end
				return {}
			end,

			keymap = {
				preset = "super-tab",
			},

			completion = {
				menu = {
					auto_show = true, -- 在命令行显示补全
				},
			},
		},
	},
}
