return {
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
				},
			},
		},
	},

	pyright = {},

	html = {},

	cssls = {},

	ts_ls = {},

	emmet_ls = {},

	clangd = {
		cmd = { "clangd", "--background-index", "--clang-tidy", "--compile-commands-dir=build" },
	},

	gopls = {},
}
