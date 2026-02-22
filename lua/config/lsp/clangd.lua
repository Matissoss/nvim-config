local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config("clangd", {
        cmd = { "clangd" },
        capabilities = capabilities,
        filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
        root_markers = { ".clangd", ".clang-tidy", ".clang-format", "compile_commands.json", "compile_flags.txt", "configure.ac", ".git" },
})

vim.lsp.enable("clangd")
