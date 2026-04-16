return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "pyright" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig", -- We still use this to bridge Mason and 0.11
    config = function()
      -- The new 0.11 way to set up 'K' and other defaults
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local opts = { buffer = args.buf }
          -- Shift + K for hover documentation
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
          -- Go to definition
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
	  vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)
        end,
      })

      -- Using the new 0.11 config method
      -- This replaces the old require('lspconfig').lua_ls.setup()
      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            diagnostics = { globals = { 'vim' } },
          },
        },
      })
      vim.lsp.config('pyright', {})

      -- Start the servers
      vim.lsp.enable('lua_ls')
      vim.lsp.enable('pyright')
	-- Inside your lsp.lua config function:
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
	-- Then add it to your server configs:
      vim.lsp.config('lua_ls', {
	  capabilities = capabilities, -- ADD THIS LINE
	  settings = {
	    Lua = { diagnostics = { globals = { 'vim' } } }
	  }
	})
    end,
  },
}
