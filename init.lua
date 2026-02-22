--
-- LAZY.NVIM
-- 	=== Setup ===

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

--
-- LAZY.NVIM
--	=== PACKAGES ===

require("lazy").setup({
    -- COLORSCHEME
    "vague-theme/vague.nvim",
    -- FILE EXPLORER
    "stevearc/oil.nvim",

    -- STARTUP
    { 'nvim-mini/mini.starter', version = false },

    -- LSP
    "neovim/nvim-lspconfig",
        -- nvim-cmp
        {
                "hrsh7th/nvim-cmp",
                "hrsh7th/cmp-nvim-lsp",
                "hrsh7th/cmp-path",
                -- snippets
                "L3MON4D3/LuaSnip",
        },
    -- DISCORD
    "vyfor/cord.nvim",

    -- TS
    "nvim-treesitter/nvim-treesitter",

    "xiyaowong/transparent.nvim",
})

--
-- BASIC CONFIG
--

vim.cmd("set number");
vim.cmd("set termguicolors");
vim.cmd("set tabstop=4");
vim.cmd("set shiftwidth=4");
vim.cmd("set expandtab");
vim.cmd("set mouse=a");
vim.cmd("set clipboard=unnamedplus");

vim.cmd("colorscheme vague");

vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
})
--
-- STATUSBAR
--
require("config.statusline")

--
-- FILE EXPLORER
--
require("config.file_explorer")

--
-- STARTUP
--
require("config.startup");

--
-- KEYBINDS
--
require("config.keybinds")

--
-- CMP
--
require("config.cmp")

--
-- LSP
--
require("config.lsp.rust")
require("config.lsp.ts_js")
require("config.lsp.html_css")
require("config.lsp.clangd")

--
-- OTHER PLUGINS
--
require("transparent").setup()
