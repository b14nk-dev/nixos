require("mini.bracketed").setup({
	-- Keep normal u and <C-r> undo behavior unchanged.
	undo = { suffix = "" },
	-- mini.indentscope owns [i and ]i.
	indent = { suffix = "" },
})
