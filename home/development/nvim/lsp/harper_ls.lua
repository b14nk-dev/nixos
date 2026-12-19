---@type vim.lsp.Config
return {
	cmd = { "harper-ls", "--stdio" },
	filetypes = {
		"bash",
		"gitcommit",
		"html",
		"javascript",
		"javascriptreact",
		"lua",
		"markdown",
		"rust",
		"sh",
		"text",
		"toml",
		"typescript",
		"typescriptreact",
		"yaml",
	},
	root_markers = { ".git" },
	settings = { ["harper-ls"] = vim.empty_dict() },
}
