return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    -- Enable the picker (this is where the PR magic happens)
    picker = { enabled = true },
    -- Enable git helpers
    git = { enabled = true },
    -- Optional: a nice dashboard to see your PRs on startup
    dashboard = { enabled = true },
  },
  keys = {
    -- Open the GitHub PR picker
    { "<leader>gp", function() Snacks.picker.git_prs() end, desc = "Git PRs" },
    -- Open GitHub Issues
    { "<leader>gi", function() Snacks.picker.git_issues() end, desc = "Git Issues" },
    -- Browse the current file/line on GitHub
    { "<leader>gb", function() Snacks.git.browse() end, desc = "Git Browse (Web)" },
    -- View Git Log
    { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
  },
}
