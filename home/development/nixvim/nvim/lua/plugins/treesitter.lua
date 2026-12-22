-- Compose files use a dotted filetype so they can have their own icon and LSP
-- settings, but they are still plain YAML for highlighting purposes.
vim.treesitter.language.register("yaml", "yaml.docker-compose")

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
	pattern = {
		"bash",
		"css",
		"dockerfile",
		"html",
		"javascript",
		"json",
		"lua",
		"markdown",
		"python",
		"query",
		"toml",
		"tsx",
		"typescript",
		"vim",
		"yaml",
		"yaml.docker-compose",
		"nix",
		"rust",
	},
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
