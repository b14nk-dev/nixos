vim.diagnostic.config({
	virtual_text = {
		spacing = 2,
		prefix = "●",
		source = "if_many",
	},
	signs = true,
	underline = true,
	severity_sort = true,

	float = {
		border = "rounded",
		source = "if_many",
		header = "",
	},
})

local icons = require("mini.icons")

-- LSP kind name (e.g. "module") -> icon and highlight group.
local function kind_icon(kind)
	if kind == nil then
		return nil
	end

	return icons.get("lsp", kind:lower())
end

-- Show kind icons instead of "[Function]" in symbol lists (gO).
local symbols_to_items = vim.lsp.util.symbols_to_items
vim.lsp.util.symbols_to_items = function(...)
	local items = symbols_to_items(...)
	for _, item in ipairs(items) do
		item.text = item.text:gsub("^%[(%a+)%]", function(kind)
			return kind_icon(kind) or kind
		end)
	end

	return items
end

-- Show the kind icon instead of "(module)" in hover docs (K).
local convert_input_to_markdown_lines = vim.lsp.util.convert_input_to_markdown_lines
vim.lsp.util.convert_input_to_markdown_lines = function(input, ...)
	if type(input) == "table" and type(input.value) == "string" then
		local kind = input.value:match("^%((%a+)%)") or input.value:match("\n%((%a+)%)")
		local icon = kind_icon(kind)
		if icon ~= nil then
			input.value = input.value:gsub("%(" .. kind .. "%)", function()
				return icon
			end, 1)
		end
	end

	return convert_input_to_markdown_lines(input, ...)
end

vim.lsp.enable({
	"nil",
	"lua_ls",
	"angularls",
	"bashls",
	"cssls",
	"dockerls",
	"eslint",
	"html",
	"harper_ls",
	"jsonls",
	"marksman",
	"pyright",
	"rust_analyzer",
	"tailwindcss",
	"taplo",
	"ts_ls",
	"yamlls",
})
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client ~= nil and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, {
				autotrigger = true,
				-- Show the kind icon next to the label instead of as a separate column.
				convert = function(item)
					local icon = kind_icon(vim.lsp.protocol.CompletionItemKind[item.kind])
					if icon == nil then
						return {}
					end

					return { abbr = icon .. " " .. item.label, kind = "" }
				end,
				-- pyright returns prefix and fuzzy matches together; keep exact
				-- prefixes above fuzzy matches that only score higher.
				cmp = function(a, b)
					local line = vim.api.nvim_get_current_line()
					local col = vim.api.nvim_win_get_cursor(0)[2]
					local prefix = (line:sub(1, col):match("[%w_]*$") or ""):lower()

					local a_prefix = vim.startswith((a.word or ""):lower(), prefix)
					local b_prefix = vim.startswith((b.word or ""):lower(), prefix)
					if a_prefix ~= b_prefix then
						return a_prefix
					end

					local a_score, b_score = a._fuzzy_score or 0, b._fuzzy_score or 0
					if a_score ~= b_score then
						return a_score > b_score
					end

					return (a.word or "") < (b.word or "")
				end,
			})
		end
	end,
})
