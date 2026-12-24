-- telescope 需要安装 ripgrep 和 cmake
return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"ahmedkhalf/project.nvim",
	},

	opts = {
		extensions = {
			fzf = {
				fuzzy = true,
				override_generic_sorter = true,
				override_file_sorter = true,
				case_mode = "smart_case",
			},
			projects = {
				hidden_files = true,
				theme = "dropdown",
				order_by = "recent",
			},
		},
	},

	config = function(_, opts)
		local telescope = require("telescope")
		telescope.setup(opts)
		-- telescope.load_extension("fzf")
		telescope.load_extension("projects")
	end,

	keys = {
		{ "<leader>f", ":Telescope find_files<CR>" },

		{
			"<leader>p",
			function()
				require("telescope").extensions.projects.projects()
			end,
		},
	},
}
