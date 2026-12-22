vim.keymap.set("n", "<leader>dd", function()
	vim.diagnostic.setqflist()
	vim.cmd("copen")
end, { desc = "Diagnostics" })
