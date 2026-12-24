local api = vim.api

api.nvim_create_autocmd("FileType", {
	pattern = "python",

	callback = function()
		vim.bo.tabstop = 2
		vim.bo.shiftwidth = 0
		vim.wo[0][0].colorcolumn = "120"
	end,
})
