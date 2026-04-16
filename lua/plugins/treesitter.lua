return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    -- Try to load treesitter configs safely
    local status, configs = pcall(require, "nvim-treesitter.configs")
    
    -- If it's not found (first boot), stop here and don't throw an error
    if not status then 
      return 
    end
    local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
    parser_config.dingo = {
        install_info = {
          url = "https://github.com/MadAppGang/dingo.nvim",
          files = { "tree-sitter-dingo/src/parser.c" },
          location = "tree-sitter-dingo", -- Add this line
          branch = "main",
        },
        filetype = "dingo",
      }

    configs.setup({
      ensure_installed = { "lua", "vim", "vimdoc", "query", "javascript", "typescript", "python", "go", "dingo"},
      auto_install = true,
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
      indent = { enable = true },
    })
  end,
}
