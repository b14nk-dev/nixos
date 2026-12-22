-- b14nk: hardcoded monochrome theme based on the current Omarchy palette.
-- This file has no runtime or plugin dependency and is safe to commit.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "b14nk"

local c = {
	bg = "#000000",
	bg_dark = "#090909",
	bg_darker = "#070707",
	panel = "#1a1a1a",
	fg = "#ffffff",
	fg_light = "#ececec",
	fg_dim = "#7a7a7a",
	fg_dark = "#505050",
	accent = "#8d8d8d",
	red = "#a4a4a4",
	yellow = "#cecece",
	orange = "#b9b9b9",
	green = "#b6b6b6",
	cyan = "#b0b0b0",
	blue = "#8d8d8d",
	magenta = "#9b9b9b",
	brown = "#5c5c5c",
}

local function set(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Editor UI.
set("Normal", { fg = c.fg, bg = "none" })
set("NormalFloat", { fg = c.fg, bg = c.bg_dark })
set("FloatBorder", { fg = c.accent, bg = c.bg_dark })
set("Cursor", { fg = c.bg, bg = c.fg })
set("CursorLine", { bg = c.bg_dark })
set("CursorLineNr", { fg = c.fg, bold = true })
set("LineNr", { fg = c.fg_dark })
set("SignColumn", { fg = c.fg_dim, bg = "none" })
set("ColorColumn", { bg = c.bg_dark })
set("Visual", { bg = c.panel })
set("Search", { fg = c.bg, bg = c.yellow, bold = true })
set("IncSearch", { fg = c.bg, bg = c.accent, bold = true })
set("CurSearch", { fg = c.bg, bg = c.fg, bold = true })
set("MatchParen", { fg = c.fg, bg = c.panel, bold = true, underline = true })
set("Folded", { fg = c.fg_dim, bg = c.bg_dark })
set("FoldColumn", { fg = c.fg_dark, bg = "none" })
set("Whitespace", { fg = c.fg_dark })
set("NonText", { fg = c.fg_dark })
set("SpecialKey", { fg = c.fg_dark })
set("EndOfBuffer", { fg = c.bg_darker })
set("WinSeparator", { fg = c.fg_dark })
set("StatusLine", { fg = c.fg, bg = c.bg_dark })
set("StatusLineNC", { fg = c.fg_dim, bg = c.bg_darker })
set("TabLine", { fg = c.fg_dim, bg = c.bg_dark })
set("TabLineFill", { bg = c.bg_darker })
set("TabLineSel", { fg = c.fg, bg = c.panel, bold = true })
set("Directory", { fg = c.accent, bold = true })
set("OilDir", { fg = c.accent, bold = true })
set("OilDirHidden", { fg = c.fg_dim })
set("OilDirIcon", { fg = c.accent })

-- Completion and command-line popups.
set("Pmenu", { fg = c.fg_light, bg = c.bg_dark })
set("PmenuSel", { fg = c.fg, bg = c.panel, bold = true })
set("PmenuSbar", { bg = c.panel })
set("PmenuThumb", { bg = c.accent })
set("WildMenu", { fg = c.bg, bg = c.accent })

-- Syntax.
set("Comment", { fg = c.fg_dim, italic = true })
set("Constant", { fg = c.orange })
set("String", { fg = c.green })
set("Character", { fg = c.green })
set("Number", { fg = c.orange })
set("Boolean", { fg = c.orange, bold = true })
set("Float", { fg = c.orange })
set("Identifier", { fg = c.fg_light })
set("Function", { fg = c.cyan })
set("Statement", { fg = c.fg, bold = true })
set("Conditional", { fg = c.fg, bold = true })
set("Repeat", { fg = c.fg, bold = true })
set("Label", { fg = c.yellow })
set("Operator", { fg = c.fg_dim })
set("Keyword", { fg = c.fg, bold = true })
set("Exception", { fg = c.red, bold = true })
set("PreProc", { fg = c.yellow })
set("Include", { fg = c.yellow })
set("Define", { fg = c.yellow })
set("Macro", { fg = c.yellow })
set("Type", { fg = c.blue })
set("StorageClass", { fg = c.blue })
set("Structure", { fg = c.blue })
set("Typedef", { fg = c.blue })
set("Special", { fg = c.magenta })
set("SpecialChar", { fg = c.magenta })
set("Tag", { fg = c.cyan })
set("Delimiter", { fg = c.fg_dim })
set("Debug", { fg = c.red })
set("Underlined", { fg = c.cyan, underline = true })
set("Error", { fg = c.red, bold = true })
set("Todo", { fg = c.bg, bg = c.yellow, bold = true })

-- Diagnostics.
set("DiagnosticError", { fg = c.red })
set("DiagnosticWarn", { fg = c.yellow })
set("DiagnosticInfo", { fg = c.cyan })
set("DiagnosticHint", { fg = c.green })
set("DiagnosticOk", { fg = c.green })
set("DiagnosticVirtualTextError", { fg = c.red, italic = true })
set("DiagnosticVirtualTextWarn", { fg = c.yellow, italic = true })
set("DiagnosticVirtualTextInfo", { fg = c.cyan, italic = true })
set("DiagnosticVirtualTextHint", { fg = c.green, italic = true })
set("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
set("DiagnosticUnderlineWarn", { sp = c.yellow, undercurl = true })
set("DiagnosticUnderlineInfo", { sp = c.cyan, undercurl = true })
set("DiagnosticUnderlineHint", { sp = c.green, undercurl = true })

-- Git and diff signs.
set("DiffAdd", { fg = c.green, bg = c.bg_dark })
set("DiffChange", { fg = c.yellow, bg = c.bg_dark })
set("DiffDelete", { fg = c.red, bg = c.bg_dark })
set("DiffText", { fg = c.fg, bg = c.panel, bold = true })

-- Native LSP and Mini UI modules.
set("LspReferenceText", { bg = c.panel })
set("LspReferenceRead", { bg = c.panel })
set("LspReferenceWrite", { bg = c.panel, underline = true })
set("MiniJump2dSpot", { fg = c.bg, bg = c.fg, bold = true })
set("MiniJump2dSpotUnique", { fg = c.bg, bg = c.yellow, bold = true })
set("MiniJump2dSpotAhead", { fg = c.fg_dim, bg = c.bg_dark })
set("MiniJump2dDim", { fg = c.fg_dark })
set("MiniIndentscopeSymbol", { fg = c.fg_dark })
set("MiniIndentscopeSymbolOff", { fg = c.bg_darker })
set("MiniTrailspace", { bg = c.red })
set("MiniHipatternsFixme", { fg = c.bg, bg = c.red, bold = true })
set("MiniHipatternsHack", { fg = c.bg, bg = c.orange, bold = true })
set("MiniHipatternsTodo", { fg = c.bg, bg = c.yellow, bold = true })
set("MiniHipatternsNote", { fg = c.bg, bg = c.cyan, bold = true })
set("MiniClueBorder", { fg = c.accent, bg = c.bg_dark })
set("MiniClueTitle", { fg = c.fg, bg = c.panel, bold = true })
set("MiniClueNextKey", { fg = c.fg, bold = true })
set("MiniClueDescGroup", { fg = c.accent, bold = true })

-- Washed-out Tree-sitter captures.
set("@comment", { link = "Comment" })
set("@comment.documentation", { fg = c.fg_dim, italic = true })
set("@comment.todo", { link = "Todo" })
set("@variable", { fg = c.fg_light })
set("@variable.builtin", { fg = c.fg_dim, italic = true })
set("@parameter", { fg = c.fg_light })
set("@property", { fg = c.fg_dim })
set("@field", { fg = c.fg_dim })
set("@function", { fg = c.fg_light })
set("@function.call", { fg = c.fg_light })
set("@function.method", { fg = c.fg_light })
set("@function.builtin", { fg = c.fg_dim })
set("@method", { fg = c.fg_light })
set("@constructor", { fg = c.fg_light })
set("@keyword", { fg = c.fg_dim, bold = true })
set("@keyword.function", { fg = c.fg_dim, bold = true })
set("@keyword.return", { fg = c.fg_dim, bold = true })
set("@conditional", { fg = c.fg_dim, bold = true })
set("@repeat", { fg = c.fg_dim, bold = true })
set("@operator", { fg = c.fg_dim })
set("@type", { fg = c.fg_light })
set("@type.builtin", { fg = c.fg_dim })
set("@constant", { fg = c.fg_dim })
set("@constant.builtin", { fg = c.fg_dim })
set("@number", { fg = c.fg_dim })
set("@boolean", { fg = c.fg_dim })
set("@string", { fg = c.fg_dim })
set("@string.escape", { fg = c.fg_light })
set("@character", { fg = c.fg_dim })
set("@punctuation.delimiter", { fg = c.fg_dark })
set("@punctuation.bracket", { fg = c.fg_dim })
set("@punctuation.special", { fg = c.fg_dim })
set("@tag", { fg = c.fg_light })
set("@tag.attribute", { fg = c.fg_dim })
set("@markup.heading", { fg = c.fg_light, bold = true })
set("@markup.link", { fg = c.fg_dim, underline = true })
set("@markup.raw", { fg = c.fg_dim })

-- Terminal palette.
local terminal = {
	c.bg, c.red, c.green, c.yellow, c.blue, c.magenta, c.cyan, c.fg,
	c.fg_dark, c.red, c.green, c.yellow, c.blue, c.magenta, c.cyan, c.fg_light,
}

for index, color in ipairs(terminal) do
	vim.g["terminal_color_" .. (index - 1)] = color
end
