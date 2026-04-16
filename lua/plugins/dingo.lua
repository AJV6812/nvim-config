return {
  {
    "MadAppGang/dingo.nvim",
    -- The plugin will load automatically when you open a .dingo file
    ft = "dingo",
    opts = {
      lsp = {
        enabled = true,
        log_level = "info",
      },
      format = {
        enabled = true,
        on_save = true,
      },
      lint = {
        enabled = true,
        on_save = true,
      },
    },
    config = function(_, opts)
      -- Initialize the plugin with the options above
      require("dingo").setup(opts)
    end,
    keys = {
      { "<leader>db", "<cmd>DingoBuild<cr>", desc = "Dingo Build" },
      { "<leader>dr", "<cmd>DingoRun<cr>", desc = "Dingo Run" },
      { "<leader>df", "<cmd>DingoFormat<cr>", desc = "Dingo Format" },
      { "<leader>dl", "<cmd>DingoLint<cr>", desc = "Dingo Lint" },
    },
  },
}
