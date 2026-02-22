local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config("html", {
        capabilities = capabilities,
        filetypes = { "html", "templ" },
        cmd = { "vscode-html-language-server", "--stdio" },
})
vim.lsp.config("cssls", {
        capabilities = capabilities,
        filetypes = { "css", "scss", "less" },
        cmd = { "vscode-css-language-server", "--stdio" },
        settings = {
                css = {
                        validate = true
                },
                less = {
                        validate = true
                },
                scss = {
                        validate = true
                }
        }
})

vim.lsp.enable("html")
vim.lsp.enable("cssls")
