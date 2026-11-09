-- Enable relative line numbers
vim.opt.relativenumber = true

-- Also show the absolute line number for the current line (Hybrid mode)
vim.opt.number = true

-- Optional: Set the width of the number column (default is 4)
vim.opt.numberwidth = 2

vim.lsp.inlay_hint.enable(false, {0});

-- Enforce Go standard indentation (Real tabs, rendered 4 spaces wide)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.opt_local.tabstop = 4      -- A tab character looks like 4 spaces
    vim.opt_local.shiftwidth = 4   -- Indentation (>>) moves 4 spaces
    vim.opt_local.softtabstop = 4  -- Backspace deletes 4 spaces worth of tab
    vim.opt_local.expandtab = false -- IMPORTANT: Use real tabs, NOT spaces!
  end,
})
