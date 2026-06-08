return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
      { "<leader>fgf", "<cmd>Telescope git_files<CR>", desc = "Git files" },
      { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope oldfiles<CR>", desc = "History" },
      { "<leader>fm", "<cmd>Telescope marks<CR>", desc = "Marks" },
    },
    opts = {
      defaults = {
        mappings = {
          i = {
            ["<C-j>"] = "move_selection_next",
            ["<C-k>"] = "move_selection_previous",
          },
        },
      },
    },
  },
  {
    "stevearc/oil.nvim",
    keys = {
      { "<C-q>", "<cmd>Oil --float<CR>", desc = "File browser" },
    },
    opts = {
      default_file_explorer = true,
      skip_confirm_for_simple_edits = true,
      view_options = { show_hidden = true },
    },
  },
  {
    "stevearc/aerial.nvim",
    keys = {
      { "<leader>ms", "<cmd>AerialToggle!<CR>", desc = "Symbols outline" },
      { "<leader>mf", "<cmd>AerialNavToggle<CR>", desc = "Symbols nav" },
    },
    opts = {
      backends = { "lsp", "treesitter", "markdown" },
    },
  },
}
