vim.keymap.set("x", "p", [["_dp]], { desc = "Paster over selection without losing yannked text" })
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete withoutt yanking" })
vim.keymap.set("n", "<leader>w", ":write<cr>", { silent = true, desc = "Save buffer" })
vim.keymap.set("n", "<Esc>", ":nohl<CR>", { desc = "Clear search highlighting", silent = true })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selector" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selector" })
vim.keymap.set("v", "<", "<gv", { desc = "Unindent and  keep selection" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent and  keep selection" })
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines without moving cursor" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result cursor centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result cursor centered" })
vim.keymap.set(
	"n",
	"<leader>s",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ desc = "Replace word cursor is pointint to" }
)
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "make file executable" })
vim.keymap.set("n", "<leader>re", "<cmd>restart<CR>", { desc = "Restart neovim (:Restart)" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition", silent = true })
vim.keymap.set("n", "<leader>bf", vim.lsp.buf.format, { desc = "Format Local buffer", silent = true })
vim.keymap.set("n", "<leader>dl", vim.diagnostic.open_float, { desc = "Show diagnostic" })
vim.keymap.set("i", "<Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
end, { expr = true, silent = true, desc = "Next completion item" })
vim.keymap.set("i", "<S-Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { expr = true, silent = true, desc = "Previous completion item" })
vim.keymap.set("i", "<C-space>", function()
	vim.lsp.completion.get()
end, { silent = true, desc = "Trigger LSP completion" })
vim.keymap.set("i", "<CR>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-y>"
	else
		return "<CR>"
	end
end, { expr = true, silent = true, desc = "Select the completion item" })
vim.keymap.set({ "i", "n" }, "<C-CR>", "<Esc>o", { silent = true, desc = "New Line below" })
vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { silent = true, desc = "Exit" })
