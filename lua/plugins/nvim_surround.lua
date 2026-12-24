-- nvim-surround
-- ys 在选定范围外插入括号
-- ds 删除选定范围外的括号
-- cs 改变选定范围外的括号
return {
	"kylechui/nvim-surround",

	-- 提供的特殊事件，想要懒加载又不知道具体什么时候加载时可以使用
	event = "VeryLazy",

	opts = {},
}
