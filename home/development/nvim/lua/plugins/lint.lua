local lint = require("lint")

lint.linters_by_ft = {
	lua = { "luacheck" },
	javascript = { "eslint" },
	javascriptreact = { "eslint" },
	typescript = { "eslint" },
	typescriptreact = { "eslint" },
	html = { "htmlhint" },
	css = { "stylelint" },
	scss = { "stylelint" },
	python = { "ruff" },
	rust = { "clippy" },
	dockerfile = { "hadolint" },
	yaml = { "yamllint" },
	["yaml.docker-compose"] = { "yamllint" },
	markdown = { "markdownlint-cli2" },
	sh = { "shellcheck" },
	bash = { "shellcheck" },
	nix = { "statix", "deadnix" },
}

lint.linters.luacheck.args = {
	"--formatter",
	"plain",
	"--codes",
	"--ranges",
	"--std",
	"luajit",
	"--read-globals",
	"vim",
	"hl",
	"--",
	"-",
}

-- Run after the formatter and after the file has reached disk.  This keeps
-- file-based linters (clippy, eslint, markdownlint, etc.) from repeatedly
-- scanning stale or unsaved contents whenever Insert mode is left.
vim.api.nvim_create_autocmd("BufWritePost", {
	group = vim.api.nvim_create_augroup("LintOnSave", { clear = true }),
	callback = function(args)
		if
			vim.api.nvim_buf_is_valid(args.buf)
			and vim.bo[args.buf].modifiable
			and not vim.bo[args.buf].readonly
			and vim.bo[args.buf].buftype == ""
		then
			lint.try_lint()
		end
	end,
})

vim.keymap.set("n", "<leader>ll", function()
	lint.try_lint()
end, { desc = "Run linter", silent = true })
