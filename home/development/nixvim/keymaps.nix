{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "x";
      key = "p";
      action = "\"_dp";
      options.desc = "Paste over selection without losing yanked text";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>d";
      action = "\"_d";
      options.desc = "Delete without yanking";
    }
    {
      mode = "n";
      key = "<leader>w";
      action = "<cmd>write<cr>";
      options.silent = true;
      options.desc = "Save buffer";
    }
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohl<CR>";
      options.silent = true;
      options.desc = "Clear search highlighting";
    }
    {
      mode = "v";
      key = "J";
      action = ":m '>+1<CR>gv=gv";
      options.desc = "Move lines down";
    }
    {
      mode = "v";
      key = "K";
      action = ":m '<-2<CR>gv=gv";
      options.desc = "Move lines up";
    }
    {
      mode = "v";
      key = "<";
      action = "<gv";
      options.desc = "Unindent and keep selection";
    }
    {
      mode = "v";
      key = ">";
      action = ">gv";
      options.desc = "Indent and keep selection";
    }
    {
      mode = "n";
      key = "J";
      action = "mzJ`z";
      options.desc = "Join lines without moving cursor";
    }
    {
      mode = "n";
      key = "<C-d>";
      action = "<C-d>zz";
      options.desc = "Half page down centered";
    }
    {
      mode = "n";
      key = "<C-u>";
      action = "<C-u>zz";
      options.desc = "Half page up centered";
    }
    {
      mode = "n";
      key = "n";
      action = "nzzzv";
      options.desc = "Next search result centered";
    }
    {
      mode = "n";
      key = "N";
      action = "Nzzzv";
      options.desc = "Previous search result centered";
    }
    {
      mode = "n";
      key = "<leader>s";
      action = ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>";
      options.desc = "Replace word under cursor";
    }
    {
      mode = "n";
      key = "<leader>x";
      action = "<cmd>!chmod +x %<CR>";
      options.silent = true;
      options.desc = "Make file executable";
    }
    {
      mode = "n";
      key = "<leader>re";
      action = "<cmd>restart<CR>";
      options.desc = "Restart Neovim";
    }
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
  ];
}
