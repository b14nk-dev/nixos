{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "gd";
      action = "<cmd>lua vim.lsp.buf.definition()<cr>";
      options.silent = true;
      options.desc = "Go to definition";
    }
    {
      mode = "n";
      key = "<leader>bf";
      action = "<cmd>lua vim.lsp.buf.format()<cr>";
      options.silent = true;
      options.desc = "Format buffer";
    }
    {
      mode = "n";
      key = "<leader>dl";
      action = "<cmd>lua vim.diagnostic.open_float()<cr>";
      options.desc = "Show diagnostic";
    }
    {
      mode = "n";
      key = "<leader>q";
      action = "<cmd>q<cr>";
      options.silent = true;
      options.desc = "Exit";
    }
    {
      mode = "n";
      key = "<leader>dd";
      action.__raw = ''
        function()
          vim.diagnostic.setqflist()
          vim.cmd("copen")
        end
      '';
      options.desc = "Diagnostics";
    }
  ];
}
