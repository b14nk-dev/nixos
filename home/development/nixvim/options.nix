{ ... }:
{
  programs.nixvim.opts = {
    number = true;
    relativenumber = true;
    expandtab = true;
    tabstop = 2;
    shiftwidth = 2;
    signcolumn = "yes";
    undofile = true;
    autoread = true;
    laststatus = 3;
    cmdheight = 0;
    inccommand = "split";
    splitbelow = true;
    splitright = true;
    autocomplete = true;
    ignorecase = true;
    smartcase = true;
    swapfile = false;
    backup = false;
    scrolloff = 10;
    colorcolumn = "0";
    termguicolors = true;
    pumheight = 10;
    completeopt = [
      "menuone"
      "noselect"
      "fuzzy"
      "popup"
    ];

  };
}
