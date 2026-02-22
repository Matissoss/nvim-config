function lsp_diagnostics()
        local buf = vim.api.nvim_get_current_buf()
        local errors = #vim.diagnostic.get(buf, { severity = vim.diagnostic.severity.ERROR })
        local warnings = #vim.diagnostic.get(buf, { severity = vim.diagnostic.severity.WARN })
        local hints = #vim.diagnostic.get(buf, { severity = vim.diagnostic.severity.HINT })
        local infos = #vim.diagnostic.get(buf, { severity = vim.diagnostic.severity.INFO })

        return string.format("E%d W%d H%d I%d", errors, warnings, hints, infos)
end

function _G.LspDiag()
        return lsp_diagnostics()
end

vim.o.statusline = "%f%m %= %l:%c %{v:lua.LspDiag()}"
