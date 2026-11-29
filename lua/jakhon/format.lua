local M = {}

-- ruff formatting does not sort imports, so apply its "organize imports" action first
local function organize_imports()
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0, name = "ruff" })) do
        local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
        params.context = { only = { "source.organizeImports" }, diagnostics = {} }
        local res = client:request_sync("textDocument/codeAction", params, 3000, 0)
        for _, action in ipairs(res and res.result or {}) do
            if not action.edit then
                -- ruff sends the edit lazily
                local resolved = client:request_sync("codeAction/resolve", action, 3000, 0)
                action = resolved and resolved.result or action
            end
            if action.edit then
                vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
            end
        end
    end
end

function M.format(opts)
    local filetype = vim.bo.filetype
    if filetype == "python" then
        organize_imports()
    end
    local preferred = ({ python = "ruff", c = "clangd", cpp = "clangd", rust = "rust-analyzer" })[filetype] or "null-ls"
    local clients = vim.lsp.get_clients({ bufnr = 0, method = "textDocument/formatting" })
    for _, client in ipairs(clients) do
        if client.name == preferred then
            vim.lsp.buf.format({ id = client.id, async = false, timeout_ms = 5000 })
            return
        end
    end
    if opts and opts.silent then
        return
    end
    vim.notify("Formatter tayyor emas: " .. preferred .. ". :LspInfo va :Mason ni tekshiring.", vim.log.levels.WARN)
end

return M
