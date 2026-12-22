{ ... }:
{
  imports = [
    ./angularls.nix
    ./bashls.nix
    ./cssls.nix
    ./dockerls.nix
    ./eslint.nix
    ./harper_ls.nix
    ./html.nix
    ./jsonls.nix
    ./lua_ls.nix
    ./marksman.nix
    ./nil.nix
    ./pyright.nix
    ./rust_analyzer.nix
    ./tailwindcss.nix
    ./taplo.nix
    ./ts_ls.nix
    ./yamlls.nix
    ./helpers.nix
  ];

  programs.nixvim = {
    diagnostic.settings = {
      virtual_text = {
        spacing = 2;
        prefix = "●";
        source = "if_many";
      };
      signs = true;
      underline = true;
      severity_sort = true;

      float = {
        border = "rounded";
        source = "if_many";
        header = "";
      };
    };

    lsp.onAttach = ''
      if client:supports_method("textDocument/completion") then
        local function kind_icon(kind)
          if kind == nil then
            return nil
          end

          return require("mini.icons").get("lsp", kind:lower())
        end

        vim.lsp.completion.enable(true, client.id, bufnr, {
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
    '';
  };

}
