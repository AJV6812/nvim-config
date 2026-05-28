return {
  "ldelossa/gh.nvim",
  dependencies = {
    {
      "ldelossa/litee.nvim",
      config = function()
        -- This initializes the UI framework
        require("litee.lib").setup({
          tree = {
            icon_set = "default", -- You can change this to "nerd" if you use a Nerd Font
          },
          panel = {
            orientation = "left",
            panel_size = 30,
          }
        })
      end,
    },
  },
  config = function()
    require("litee.gh").setup()
  end,
}
