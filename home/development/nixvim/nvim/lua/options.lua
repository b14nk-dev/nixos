vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.signcolumn = "yes"
vim.opt.undofile = true
vim.opt.autoread = true
vim.opt.laststatus = 3
vim.opt.cmdheight = 0
vim.opt.inccommand = "split"
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.clipboard:append("unnamedplus")
vim.opt.isfname:append("@-@")
vim.opt.scrolloff = 10
vim.opt.colorcolumn = "0"
vim.opt.termguicolors = true
-- Show at most 10 completion candidates (best matches first, the rest are
-- reachable with <C-n> / <C-p>).
vim.opt.pumheight = 10
vim.opt.completeopt = {
	"menuone",
	"noselect",
	"fuzzy",
	"popup",
}
vim.opt.autocomplete = true
vim.opt.complete = {
	".",
	"w",
	"b",
	"u",
	"o",
}
vim.opt.shortmess:append("c")
