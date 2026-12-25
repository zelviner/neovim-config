-- nvim-treesitter

return {
	"nvim-treesitter/nvim-treesitter",

	branch = "main",

	lazy = false,

	build = ":TSUpdate",

	config = function()
		if vim.fn.executable("tree-sitter") == 1 then
			require("nvim-treesitter").install({ "toml", "c", "cpp", "go" })
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "lua", "toml", "c", "cpp", "go" },
			callback = function(event)
				if vim.treesitter.language.add(vim.bo[event.buf].filetype) then
					vim.treesitter.start(event.buf)
				end
			end,
		})
	end,
}
