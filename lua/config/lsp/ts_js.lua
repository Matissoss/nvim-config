local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config("ts_ls", {
	cmd = {"/usr/local/bin/typescript-language-server", "--stdio"},
	filetypes = { "javascript", "javascriptreact", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
	init_info = {
  		hostInfo = "neovim"
	},
        capabilities = capabilities
})

vim.lsp.enable("ts_ls")
