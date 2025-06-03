return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "ahmedkhalf/project.nvim",
  },

  event = "VeryLazy",

  config = function()
    -- project.nvim 需要单独初始化
    require("project_nvim").setup({
      detection_methods = { "pattern" },
      patterns = { ".git", "go.mod", "package.json", "pyproject.toml" },
    })

    local telescope = require("telescope")
    telescope.setup({
      defaults = {},

      pickers = {
        find_files = {
          previewer = true,
        },
      },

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
    })

    -- 加载插件
    telescope.load_extension("projects")
  end,

  keys = {
    {
      "<leader>ff",
      function()
        require("telescope.builtin").find_files()
      end,
      mode = "n",
      desc = "Telescope find files",
    },
    {
      "<leader>fg",
      function()
        require("telescope.builtin").live_grep()
      end,
      mode = "n",
      desc = "Telescope live grep",
    },
    {
      "<leader>fb",
      function()
        require("telescope.builtin").buffers()
      end,
      mode = "n",
      desc = "Telescope buffers",
    },
    {
      "<leader>fh",
      function()
        require("telescope.builtin").help_tags()
      end,
      mode = "n",
      desc = "Telescope help tags",
    },
    {
      "<leader>p",
      function()
        require("telescope").extensions.projects.projects()
      end,
      mode = "n",
      desc = "Telescope recent projects",
    },
    {
      "gd",
      function()
        require("telescope.builtin").lsp_definitions()
      end,
      mode = "n",
      desc = "Telescope Go to Definition",
    },
    },
}
