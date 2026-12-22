{ ... }:
{
  programs.nixvim.plugins.mini.modules.pairs = {
    modes = {
      insert = true;
      command = false;
      terminal = false;
    };
  };
}
