-- b14nk-color: a subdued color variant of the hardcoded b14nk theme.
-- Activate with :colorscheme b14nk-color.

vim.cmd.colorscheme("b14nk")

local c = {
	red = "#c28f92",
	yellow = "#c6ad78",
	orange = "#c49b78",
	green = "#9dbb9d",
	cyan = "#86b5b5",
	blue = "#8ea8c8",
	magenta = "#b39abf",
	accent = "#8295b0",
	muted = "#777f8a",
	panel = "#1a1b20",
	background = "#090a0d",
}

local function set(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Keep the editor quiet; reserve color for semantic information.
set("Normal", { fg = "#e5e7eb", bg = "none" })
set("NormalFloat", { fg = "#e5e7eb", bg = c.background })
set("FloatBorder", { fg = c.accent, bg = c.background })
set("Visual", { bg = c.panel })
set("CursorLine", { bg = "#101217" })
set("CursorLineNr", { fg = c.accent, bold = true })
set("LineNr", { fg = c.muted })
set("WinSeparator", { fg = "#30343c" })
set("Pmenu", { fg = "#d7dbe2", bg = c.background })
set("PmenuSel", { fg = "#f0f1f3", bg = c.panel, bold = true })
set("PmenuThumb", { bg = c.accent })
set("Directory", { fg = c.blue, bold = true })
set("OilDir", { fg = c.blue, bold = true })
set("OilDirHidden", { fg = c.muted })
set("OilDirIcon", { fg = c.blue })

-- Muted semantic syntax colors.
set("Comment", { fg = c.muted, italic = true })
set("Constant", { fg = c.orange })
set("String", { fg = c.green })
set("Number", { fg = c.orange })
set("Boolean", { fg = c.orange })
set("Function", { fg = c.cyan })
set("Keyword", { fg = c.magenta, bold = true })
set("Statement", { fg = c.magenta, bold = true })
set("Type", { fg = c.blue })
set("Identifier", { fg = "#d3d6dc" })
set("Operator", { fg = "#a6adb8" })
set("Special", { fg = c.yellow })
set("Tag", { fg = c.red })
set("Delimiter", { fg = "#9ca3ad" })
set("Todo", { fg = "#15171b", bg = c.yellow, bold = true })

-- Muted Tree-sitter captures.
set("@comment", { link = "Comment" })
set("@comment.documentation", { fg = c.muted, italic = true })
set("@comment.todo", { link = "Todo" })
set("@variable", { fg = "#d3d6dc" })
set("@variable.builtin", { fg = c.muted, italic = true })
set("@parameter", { fg = "#d3d6dc" })
set("@property", { fg = c.blue })
set("@field", { fg = c.blue })
set("@function", { fg = c.cyan })
set("@function.call", { fg = c.cyan })
set("@function.method", { fg = c.cyan })
set("@function.builtin", { fg = c.blue })
set("@method", { fg = c.cyan })
set("@constructor", { fg = c.yellow })
set("@keyword", { fg = c.magenta, bold = true })
set("@keyword.function", { fg = c.magenta, bold = true })
set("@keyword.return", { fg = c.magenta, bold = true })
set("@conditional", { fg = c.magenta, bold = true })
set("@repeat", { fg = c.magenta, bold = true })
set("@operator", { fg = "#a6adb8" })
set("@type", { fg = c.blue })
set("@type.builtin", { fg = c.blue })
set("@constant", { fg = c.yellow })
set("@constant.builtin", { fg = c.orange })
set("@number", { fg = c.orange })
set("@boolean", { fg = c.orange })
set("@string", { fg = c.green })
set("@string.escape", { fg = c.yellow })
set("@character", { fg = c.green })
set("@punctuation.delimiter", { fg = "#7f8792" })
set("@punctuation.bracket", { fg = "#a6adb8" })
set("@tag", { fg = c.red })
set("@tag.attribute", { fg = c.yellow })
set("@markup.heading", { fg = c.blue, bold = true })
set("@markup.link", { fg = c.cyan, underline = true })
set("@markup.raw", { fg = c.green })

-- Other UI feedback.
set("DiagnosticError", { fg = c.red })
set("DiagnosticWarn", { fg = c.yellow })
set("DiagnosticInfo", { fg = c.cyan })
set("DiagnosticHint", { fg = c.green })
set("DiagnosticVirtualTextError", { fg = c.red, italic = true })
set("DiagnosticVirtualTextWarn", { fg = c.yellow, italic = true })
set("DiagnosticVirtualTextInfo", { fg = c.cyan, italic = true })
set("DiagnosticVirtualTextHint", { fg = c.green, italic = true })
set("DiffAdd", { fg = c.green, bg = "#101713" })
set("DiffChange", { fg = c.yellow, bg = "#17150f" })
set("DiffDelete", { fg = c.red, bg = "#181012" })
set("DiffText", { fg = "#e5e7eb", bg = c.panel, bold = true })
set("MiniJump2dSpot", { fg = "#15171b", bg = c.cyan, bold = true })
set("MiniJump2dSpotUnique", { fg = "#15171b", bg = c.yellow, bold = true })
set("MiniIndentscopeSymbol", { fg = "#4c5663" })
set("MiniTrailspace", { bg = c.red })
set("MiniClueBorder", { fg = c.accent, bg = c.background })
set("MiniClueTitle", { fg = c.accent, bg = c.panel, bold = true })
set("MiniClueNextKey", { fg = c.cyan, bold = true })
set("MiniClueDescGroup", { fg = c.accent, bold = true })

vim.g.colors_name = "b14nk-color"
