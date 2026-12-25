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
  ];
}
