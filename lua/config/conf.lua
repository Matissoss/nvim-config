
-- colorscheme
local fg      = "#E0E0E0";
local accent0 = "#D87C4A";
local accent1 = "#D87C4A";
local bg      = "#141618";

-- start

function hl(group_name, bg_fg)
	vim.api.nvim_set_hl(0, group_name, bg_fg)
end

hl("Normal", {bg=bg, fg=fg})
hl("EndOfBuffer", {bg=bg, fg=accent1})
hl("Cursor", {bg=fg,fg=bg})
hl("CursorColumn", {bg=accent1})
hl("Comment", {fg=accent1})

hl("luaFunction", {fg=accent1})
hl("luaTable", {fg=accent1})
hl("luaIn", {fg=accent1})
hl("Delimeter", {fg=accent1})
hl("Character", {fg=accent1})
hl("Boolean", {fg=accent1})
hl("Float", {fg=accent1})
hl("Keyword", {fg=accent0})
hl("Statement", {fg=accent1})
hl("Operator", {fg=fg})
hl("Type", {fg=fg})
hl("Function", {fg=fg})
hl("Identifier", {fg=fg})
hl("Constant", {fg=fg})
hl("Error", {fg=fg})
hl("Structure", {fg=accent0})
hl("String", {fg=accent0})
hl("rustLifetime", {fg=accent1})
hl("Directory", {fg=fg})
hl("StatusLine", {bg=bg, fg=accent1})
hl("StorageClass", {fg=fg})

-- keybindings

vim.keymap.set("n", "q", ":q<CR>", {})
vim.keymap.set("n", "Fi", ":Oil<CR>", {})
vim.keymap.set("n", "Todo", ":TodoTxt<CR>", {})
vim.keymap.set("i", "<C-f>", "<C-x><C-o>", {})

-- file explorer setup

require("oil").setup({
	columns = {
		"permissions",
		"size",
		"mtime"
	},
	view_options = {
		show_hidden = true,
	}
})

-- statusbar setup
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
