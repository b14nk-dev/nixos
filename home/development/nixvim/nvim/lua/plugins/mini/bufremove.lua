local MiniBufremove = require("mini.bufremove")

MiniBufremove.setup({ silent = true })

vim.keymap.set("n", "<leader>c", function()
	MiniBufremove.delete(0)
end, { desc = "Close current buffer", silent = true })
