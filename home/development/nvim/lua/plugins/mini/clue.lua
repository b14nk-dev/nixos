local MiniClue = require("mini.clue")

MiniClue.setup({
	triggers = {
		{ mode = { "n", "x" }, keys = "<Leader>" },
		{ mode = { "n", "x", "o" }, keys = "g" },
		{ mode = "n", keys = "z" },
		{ mode = "n", keys = "<C-w>" },
		{ mode = "i", keys = "<C-x>" },
		{ mode = { "n", "x", "o" }, keys = "[" },
		{ mode = { "n", "x", "o" }, keys = "]" },
	},
	clues = {
		MiniClue.gen_clues.builtin_completion(),
		MiniClue.gen_clues.g(),
		MiniClue.gen_clues.marks(),
		MiniClue.gen_clues.registers(),
		-- No submodes: a window command is executed once and the query ends by
		-- itself, so there is no lingering menu that needs <Esc> to dismiss.
		MiniClue.gen_clues.windows(),
		MiniClue.gen_clues.z(),
		{ mode = "n", keys = "<Leader>f", desc = "+Find" },
		{ mode = "n", keys = "<Leader>p", desc = "+Pick" },
		{ mode = "n", keys = "<Leader>d", desc = "+Diagnostics / Delete" },
		{ mode = { "n", "x" }, keys = "<Leader>m", desc = "+Move" },
		{ mode = "n", keys = "<Leader>t", desc = "+Trailing whitespace" },
	},
	window = {
		delay = 300,
		config = {
			anchor = "SE",
			row = "auto",
			col = "auto",
			border = "rounded",
			width = "auto",
		},
	},
})
