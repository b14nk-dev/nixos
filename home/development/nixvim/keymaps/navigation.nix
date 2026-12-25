{ ... }:
{
  programs.nixvim.keymaps = [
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
  ];
}
