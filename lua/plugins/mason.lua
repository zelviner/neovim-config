-- mason language server 管理器
return {
	"mason-org/mason.nvim",
	dependencies = {
		"neovim/nvim-lspconfig", -- 提供一些语言服务器的默认配置
		"mason-org/mason-lspconfig.nvim",
	},

	event = "VeryLazy",

	opts = {
		ui = {
			icons = {
				package_installed = "✓",
				package_pending = "➜",
				package_uninstalled = "✗",
			},
		},
	},

	config = function(_, opts)
		require("mason").setup(opts)
		local servers = require("code.servers")
		local missing = {}
		vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

		for name, config in pairs(servers) do
			vim.lsp.config(name, config)
			local cmd = vim.lsp.config[name].cmd
			if type(cmd) == "table" and vim.fn.executable(cmd[1]) == 1 then
				vim.lsp.enable(name)
			else
				table.insert(missing, name)
			end
		end

		require("mason-lspconfig").setup({
			ensure_installed = missing,
			automatic_enable = missing,
		})

		-- 格式化工具由 Conform 调用，单独安装缺失的工具。
		local tools = { "clang-format", "stylua", "isort", "black" }
		if vim.fn.executable("prettierd") == 0 then
			table.insert(tools, "prettier")
		end
		local formatters = vim.tbl_filter(function(tool)
			return vim.fn.executable(tool) == 0
		end, tools)
		if #formatters > 0 then
			local registry = require("mason-registry")
			registry.refresh(vim.schedule_wrap(function()
				for _, name in ipairs(formatters) do
					if registry.has_package(name) then
						local package = registry.get_package(name)
						if not package:is_installed() and not package:is_installing() then
							package:install()
						end
					end
				end
			end))
		end

		vim.diagnostic.config({
			virtual_text = true,
			update_in_insert = true,
		})
	end,
}
