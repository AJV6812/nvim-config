require("options")
require("config.lazy")

vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format({ async = true }) end, {})
-- Yank to system clipboard
--vim.keymap.set({"n", "v"}, "y", [["+y]], { desc = "Yank to system clipboard" })
--vim.keymap.set("n", "Y", [["+Y]], { desc = "Yank line to system clipboard" })

-- Paste from system clipboard
--vim.keymap.set({"n", "v"}, "p", [["+p]], { desc = "Paste from system clipboard" })
--vim.keymap.set('n', 'gl', vim.diagnostic.open_float, { desc = "Show diagnostic float" })
-- =====================================================================
-- GO AUTO-FORMATTING & IMPORTS
-- =====================================================================

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.c", "*.cpp", "*.h", "*.hpp" },
  callback = function(args)
    vim.lsp.buf.format({
      filter = function(client)
        return client.name == "clangd"
      end,
      bufnr = args.buf,
    })
  end,
}) 


vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    -- 1. Organize Imports
    local params = vim.lsp.util.make_range_params()
    params.context = {only = {"source.organizeImports"}}
    local result = vim.lsp.buf_request_sync(0, "textDocument/codeAction", params, 1000)
    for cid, res in pairs(result or {}) do
      for _, r in pairs(res.result or {}) do
        if r.edit then
          local enc = (vim.lsp.get_client_by_id(cid) or {}).offset_encoding or "utf-16"
          vim.lsp.util.apply_workspace_edit(r.edit, enc)
        end
      end
    end
    -- 2. Format the file
    vim.lsp.buf.format({ async = false })
  end
})
