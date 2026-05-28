-- lua/plugins/dingo.lua
return {
  {
    "MadAppGang/dingo.nvim",
    ft = "dingo",
    opts = {
      lsp = { enabled = true },
      format = { on_save = true },
      lint = { on_save = true },
    },
    keys = {
      { "<leader>cB", "<cmd>DingoBuild<cr>", desc = "Build (Dingo)" },
      { "<leader>cR", "<cmd>DingoRun<cr>", desc = "Run (Dingo)" },
      { "<leader>cT", "<cmd>DingoTranspile<cr>", desc = "Transpile (Dingo)" },
    },
  },

  -- Ensure gopls is installed via Mason
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "gopls" })
    end,
  },
}
