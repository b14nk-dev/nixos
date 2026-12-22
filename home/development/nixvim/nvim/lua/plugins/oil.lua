local Oil = require("oil")
Oil.setup({
	float = {
		padding = 2,
		max_width = 0.8,
		max_height = 0.7,
		border = "rounded",
		win_options = {
			winblend = 0,
		},
	},

	keymaps = {
		["q"] = { "actions.close", mode = "n" },
	},
})
vim.keymap.set("n", "<leader>e", function()
	Oil.toggle_float()
end, { desc = "File Explorer" })
