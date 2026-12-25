{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "i";
      key = "<Tab>";
      action.__raw = ''
        function()
          return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
        end
      '';
      options.expr = true;
      options.silent = true;
      options.desc = "Next completion item";
    }
    {
      mode = "i";
      key = "<S-Tab>";
      action.__raw = ''
        function()
          return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
        end
      '';
      options.expr = true;
      options.silent = true;
      options.desc = "Previous completion item";
    }
    {
      mode = "i";
      key = "<C-space>";
      action.__raw = ''
        function()
          vim.lsp.completion.get()
        end
      '';
      options.silent = true;
      options.desc = "Trigger LSP completion";
    }
    {
      mode = "i";
      key = "<CR>";
      action.__raw = ''
        function()
          if vim.fn.pumvisible() == 1 then
            return "<C-y>"
          else
            return "<CR>"
          end
        end
      '';
      options.expr = true;
      options.silent = true;
      options.desc = "Select the completion item";
    }
    {
      mode = [
        "i"
        "n"
      ];
      key = "<C-CR>";
      action = "<Esc>o";
      options.silent = true;
      options.desc = "New line below";
    }
  ];
}
