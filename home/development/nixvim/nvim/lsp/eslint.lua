---@type vim.lsp.Config
return {
	cmd = { "vscode-eslint-language-server", "--stdio" },
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "svelte", "astro" },
	workspace_required = true,
	root_markers = {
		"eslint.config.js",
		"eslint.config.mjs",
		"eslint.config.cjs",
		"eslint.config.ts",
		"eslint.config.mts",
		"eslint.config.cts",
		".eslintrc",
		".eslintrc.json",
		".eslintrc.js",
		"package.json",
		".git",
	},
	-- The extracted server has no defaults of its own: every key it reads must
	-- be present here. Missing `nodePath` makes diagnostics fail with
	-- "The \"path\" argument must be of type string. Received undefined";
	-- missing `experimental` or `problems` crashes it the same way.
	settings = {
		validate = "on",
		format = true,
		run = "onType",
		nodePath = "",
		experimental = {},
		problems = { shortenToSingleLine = false },
		rulesCustomizations = {},
		useESLintClass = false,
		quiet = false,
		onIgnoredFiles = "off",
		codeActionOnSave = { enable = false, mode = "all" },
		workingDirectory = { mode = "auto" },
		codeAction = {
			disableRuleComment = { enable = true, location = "separateLine" },
			showDocumentation = { enable = true },
		},
	},
	before_init = function(_, config)
		-- The server searches for configs relative to the workspace folder.
		-- That is a VS Code concept, so tell it about the root explicitly.
		if config.root_dir ~= nil then
			config.settings.workspaceFolder = {
				uri = vim.uri_from_fname(config.root_dir),
				name = vim.fn.fnamemodify(config.root_dir, ":t"),
			}
		end
	end,
	handlers = {
		-- The server sends these as custom requests. Unhandled requests get a
		-- MethodNotFound response, which crashes the server, so answer them.
		["eslint/openDoc"] = function(_, result)
			if result ~= nil then
				vim.ui.open(result.url)
			end
			return {}
		end,
		["eslint/confirmESLintExecution"] = function()
			return 4
		end,
		["eslint/probeFailed"] = function()
			return {}
		end,
		["eslint/noLibrary"] = function()
			return {}
		end,
	},
}
