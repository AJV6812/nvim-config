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
        ensure_installed = { "lua_ls", "pyright" ,"clangd","ts_ls","rust_analyzer"},
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
--      1. Setup global LspAttach Keymaps
     vim.api.nvim_create_autocmd('LspAttach', {
       callback = function(args)
         local opts = { buffer = args.buf }
         vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
         vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
	 vim.keymap.set('n','gD', vim.lsp.buf.declaration,opts)
         vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)
       end,
     })

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = {
    "*.ts",
    "*.tsx",
    "*.js",
    "*.jsx",
    "*.py",
    "*.rs",
  },
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

--      2. Fetch Completion Capabilities
     local capabilities = require('cmp_nvim_lsp').default_capabilities()

--      3. Define Server Configurations (Neovim 0.11 approach)
     vim.lsp.config('lua_ls', {
       capabilities = capabilities,
       settings = {
         Lua = { diagnostics = { globals = { 'vim' } } }
       }
     })

     vim.lsp.config('pyright', {
       capabilities = capabilities,
     })

 --     4. THE FIX: Define dingo-lsp strictly bound to its filetype
     vim.lsp.config('dingo_lsp', {
       cmd = { "dingo-lsp" }, -- We may need to change this to an absolute path
       filetypes = { "dingo" },
       capabilities = capabilities,
	root_dir = vim.fs.root(0, { "go.mod", ".git", ".dingo" }),
     })
     vim.lsp.config("clangd", {
        capabilities = capabilities,
        cmd = { "clangd" },
        filetypes = { "c", "cpp", "objc", "objcpp" },
        root_dir = vim.fs.root(0, { "compile_commands.json", "compile_flags.txt", ".git" }),
      })

vim.lsp.config("rust_analyzer", {
  capabilities = capabilities,
  filetypes = { "rust" },
  root_dir = vim.fs.root(0, {
    "Cargo.toml",
    "rust-project.json",
    ".git",
  }),
})

      vim.lsp.config("ts_ls",{capabilities = capabilities, filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
  root_dir = vim.fs.root(0, { "package.json", "tsconfig.json", ".git" })})

vim.lsp.buf.format({
  async = false,
  filter = function(client)
    return client.name == "null-ls"
  end,
})

     -- 5. Enable the servers
     vim.lsp.enable('lua_ls')
     vim.lsp.enable('pyright')
     vim.lsp.enable('dingo_lsp')
     vim.lsp.enable('clangd')
     vim.lsp.enable('ts_ls')
     vim.lsp.enable("rust_analyzer")
    end,
  },
}
