return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      
      -- 1. Configure the server using the new native API
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            analyses = {
              unusedparams = true,
              shadow = true,
            },
            staticcheck = true,
            gofumpt = true,
            usePlaceholders = true,
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              constantValues = true,
              parameterNames = true,
            },
          },
        },
      })

      -- 2. Explicitly enable the server so it attaches to your Go files
      vim.lsp.enable("gopls")
      
    end,
  },
}
