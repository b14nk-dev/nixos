-- Docker filetypes.
--
-- Neovim core already recognises:
--   Dockerfile, Dockerfile.<variant>, <name>.dockerfile,
--   Containerfile and Containerfile.<variant>
--
-- Map everything else Docker tooling uses here so syntax, LSP, linting,
-- formatting, treesitter and icons all work without extra plugins.

local compose = "yaml.docker-compose"

vim.filetype.add({
	pattern = {
		-- compose.yaml / compose.yml
		["[Cc]ompose%.ya?ml"] = compose,
		-- docker-compose.yaml / docker-compose.yml
		["[Dd]ocker%-[Cc]ompose%.ya?ml"] = compose,
		-- compose.override.yml, compose.dev.yaml, ...
		["[Cc]ompose%..+%.ya?ml"] = compose,
		-- docker-compose.override.yml, docker-compose.prod.yaml, ...
		["[Dd]ocker%-[Cc]ompose%..+%.ya?ml"] = compose,
		-- app.Containerfile / app.containerfile (core covers Containerfile*)
		[".*%.Containerfile"] = "dockerfile",
		[".*%.containerfile"] = "dockerfile",
		-- Dockerfile-dev, Dockerfile_test, Containerfile-alpine, ...
		["[Dd]ockerfile[%-_].+"] = "dockerfile",
		["[Cc]ontainerfile[%-_].+"] = "dockerfile",
		-- devcontainer.json allows comments
		["devcontainer%.json"] = "jsonc",
	},
})
