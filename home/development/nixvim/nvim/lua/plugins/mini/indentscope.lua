local MiniIndentscope = require("mini.indentscope")

MiniIndentscope.setup({
	draw = {
		animation = MiniIndentscope.gen_animation.none(),
		delay = 50,
	},
	mappings = {
		object_scope = "",
		object_scope_with_border = "",
		goto_top = "[i",
		goto_bottom = "]i",
	},
	options = {
		n_lines = 200,
	},
	symbol = "╎",
})
