-- vim-illuminate 自动高亮光标下字符

return {
	"RRethy/vim-illuminate",
	config = function()
		require("illuminate").configure({
			delay = 200,
			filetypes_denylist = { "NvimTree", "dashboard" },
		})
	end,
}
