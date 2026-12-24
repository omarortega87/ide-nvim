vim.opt.completeopt = { "menuone", "noselect", "popup" }

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local buf = ev.buf

    local map = function(keys, func, desc, mode)
      vim.keymap.set(mode or "n", keys, func, {
        buffer = buf,
        desc = "LSP: " .. desc,
      })
    end

    -- Navigation
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gi", vim.lsp.buf.implementation, "Go to implementation")
    map("gr", vim.lsp.buf.references, "Find references")
    map("<leader>D", vim.lsp.buf.type_definition, "Go to type definition")

    -- Information and refactoring
    map("K", vim.lsp.buf.hover, "Hover documentation")
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
    map("<leader>f", function()
      vim.lsp.buf.format({ bufnr = buf })
    end, "Format buffer")

    -- Diagnostics
    map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
    map("]d", vim.diagnostic.goto_next, "Next diagnostic")
    map("<leader>sd", vim.diagnostic.open_float, "Show diagnostic")
    map("<leader>q", vim.diagnostic.setloclist, "Diagnostics to location list")

    -- Built-in completion, when supported
--    if client and client:supports_method("textDocument/completion") then
--      vim.lsp.completion.enable(true, client.id, buf, {
--        autotrigger = true,
--      })
--    end
  end,
})

