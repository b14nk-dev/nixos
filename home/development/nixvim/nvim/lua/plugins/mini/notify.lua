local MiniNotify = require("mini.notify")

MiniNotify.setup({
	-- LSP progress (indexing, linting, ...) is status, not a problem.
	lsp_progress = { enable = false },
	content = {
		format = function(notif)
			return notif.msg
		end,
	},
})

-- Neovim passes language-server messages through `vim.notify` as
-- "LSP[client] ...". Those are routine lint/diagnostic feedback, so drop them
-- from the popup. Real problems (config errors, broken plugins, updates) still
-- come through.
local notify = vim.notify
vim.notify = function(msg, level, opts)
	if type(msg) == "string" and msg:match("^LSP%[") then
		return
	end

	return notify(msg, level, opts)
end
