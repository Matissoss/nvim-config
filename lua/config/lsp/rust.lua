local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config('rust_analyzer', {
	cmd = {"/home/mateus/.cargo/bin/rust-analyzer"},
	capabilities = capabilities,
	filetypes = { "rust" },
	settings = {
		['rust-analyzer'] = {
			diagnostics = {
				enable = true;
			}
		}
	},
	on_attach = function(client, bufnr)
		vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
	end
})

----[[[
for _, method in ipairs({ 'textDocument/diagnostic', 'workspace/diagnostic' }) do
    local default_diagnostic_handler = vim.lsp.handlers[method]
    vim.lsp.handlers[method] = function(err, result, context, config)
        if err ~= nil and err.code == -32802 then
            return
        end
        return default_diagnostic_handler(err, result, context, config)
    end
end
----]]]

vim.lsp.enable('rust_analyzer')
