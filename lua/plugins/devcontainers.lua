return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    lazy = false, -- ADD THIS: Forces the plugin to load immediately
    config = function()
      require("toggleterm").setup({
        direction = "horizontal", 
        size = 15, 
      })
    end
  },
  {
    "erichlf/devcontainer-cli.nvim",
    dependencies = { "akinsho/toggleterm.nvim" },
    config = function()
      require("devcontainer-cli").setup({
        remove_existing_container = false, 
        toplevel = true,
      })
    end,
  }
}
