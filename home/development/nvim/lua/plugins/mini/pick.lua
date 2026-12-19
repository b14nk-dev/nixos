local MiniPick = require("mini.pick")

local ignore = {
	"!node_modules/**",
	"!dist/**",
	"!*.lock",
}

MiniPick.setup({
	window = {
		config = function()
			local height = math.floor(vim.o.lines * 0.5)
			local width = math.floor(vim.o.columns * 0.5)
			return {
				relative = "editor",
				anchor = "NW",
				row = math.floor((vim.o.lines - height) / 2 - 1),
				col = math.floor((vim.o.columns - width) / 2),
				width = width,
				height = height,
				border = "rounded",
			}
		end,
		prompt_prefix = "󰍉: ",
	},
})

vim.keymap.set("n", "<leader>ff", function()
	MiniPick.builtin.files({
		tool = "rg",
		globs = ignore,
	})
end, { desc = "Mini File Picker" })

vim.keymap.set("n", "<leader>fw", function()
	MiniPick.builtin.grep({
		pattern = vim.fn.expand("<cword>"),
		tool = "rg",
		globs = ignore,
	})
end, { desc = "Mini word search" })

vim.keymap.set("n", "<leader>fh", function()
	MiniPick.builtin.help()
end, { desc = "Mini help" })

vim.keymap.set("n", "<leader>fb", function()
	MiniPick.builtin.buffers()
end, { desc = "Search open buffers" })
