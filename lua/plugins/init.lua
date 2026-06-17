return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    opts = function(_, opts)
      opts.defaults = opts.defaults or {}
      opts.defaults.file_ignore_patterns = opts.defaults.file_ignore_patterns or {}

      vim.list_extend(opts.defaults.file_ignore_patterns, {
        "%.git/",
      })

      opts.pickers = opts.pickers or {}
      opts.pickers.find_files = opts.pickers.find_files or {}

      -- Show dotfiles in <leader>ff, but ignore .git/
      opts.pickers.find_files.hidden = true
    end,
  },


  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
