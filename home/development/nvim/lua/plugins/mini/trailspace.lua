local MiniTrailspace = require("mini.trailspace")

MiniTrailspace.setup({
	only_in_normal_buffers = true,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	group = vim.api.nvim_create_augroup("MiniTrailspaceOnSave", { clear = true }),
	callback = function(args)
		local bufnr = args.buf

		if vim.bo[bufnr].modifiable and vim.bo[bufnr].buftype == "" then
			MiniTrailspace.trim()
		end
	end,
})

vim.keymap.set("n", "<leader>tw", function()
	MiniTrailspace.trim()
end, { desc = "Trim trailing whitespace", silent = true })

vim.keymap.set("n", "<leader>tW", function()
	MiniTrailspace.trim_last_lines()
end, { desc = "Trim trailing empty lines", silent = true })
