return {
  {
    "folke/tokyonight.nvim",
    lazy = false,    -- Load immediately on startup
    priority = 1000, -- Make sure it loads before everything else
    config = function()
      -- The maintainer recommends these settings for the best look
      require("tokyonight").setup({
        -- Optional: you can toggle these if you prefer
        italic_comments = true,
        transparent_bg = false,
      })
      
      -- Activate the theme
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
