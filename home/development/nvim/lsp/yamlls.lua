---@type vim.lsp.Config
return {
	cmd = { "yaml-language-server", "--stdio" },
	filetypes = { "yaml", "yaml.docker-compose" },
	root_markers = { ".yamllint", "package.json", ".git" },
	settings = {
		yaml = {
			validate = true,
			completion = true,
			hover = true,
			-- The schema store already ships Compose schemas; matching is done
			-- on the file name, so it works for compose.yaml as well as
			-- docker-compose*.yml.
			schemaStore = { enable = true },
		},
	},
}
