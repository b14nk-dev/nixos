local MiniJump2d = require("mini.jump2d")

MiniJump2d.setup({
	allowed_lines = {
		blank = false,
	},
	allowed_windows = {
		current = true,
		not_current = false,
	},
	view = {
		n_steps_ahead = 1,
	},
})

vim.keymap.set({ "n", "x", "o" }, "<leader>j", function()
	MiniJump2d.start(MiniJump2d.builtin_opts.word_start)
end, { desc = "Jump to visible word", silent = true })
