{ ... }:
{
  # Mini.icons-aware replacements for LSP kind labels.
  programs.nixvim.extraConfigLua = ''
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
  '';
}
