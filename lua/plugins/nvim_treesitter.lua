-- nvim-treesitter

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",

	dependencies = {
		{
			"nvim-treesitter/nvim-treesitter-textobjects",
			branch = "main",
			opts = { select = { lookahead = true } },
		},
	},

	config = function()
		if vim.fn.executable("tree-sitter") == 1 then
			require("nvim-treesitter").install({
				"toml", "c", "cpp", "go", "lua", "vim", "bash", "json", "markdown",
				"yaml", "html", "css", "javascript", "typescript",
			})
		end

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(event)
				local lang = vim.treesitter.language.get_lang(vim.bo[event.buf].filetype)
				if lang and vim.treesitter.language.add(lang) then
					vim.treesitter.start(event.buf, lang)
					if vim.treesitter.query.get(lang, "indents") then
						vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end
			end,
		})

		local select = require("nvim-treesitter-textobjects.select")
		for key, query in pairs({
			af = "@function.outer",
			["if"] = "@function.inner",
			ac = "@class.outer",
			ic = "@class.inner",
		}) do
			vim.keymap.set({ "x", "o" }, key, function()
				select.select_textobject(query, "textobjects")
			end)
		end
	end,
}
