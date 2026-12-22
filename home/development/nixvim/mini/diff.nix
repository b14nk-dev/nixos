{ ... }:
{
  programs.nixvim.plugins.mini.modules.diff = {
    source = {
      __raw = ''require("mini.diff").gen_source.git()'';
    };
  };
}
