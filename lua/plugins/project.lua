return {
	"ahmedkhalf/project.nvim",

	opts = {
		detection_methods = { "pattern" },
		patterns = { ".git", "go.mod", "package.json", "pyproject.toml", "CMakeLists.txt" },
	},

	config = function(_, opts)
		require("project_nvim").setup(opts)
	end,
}
