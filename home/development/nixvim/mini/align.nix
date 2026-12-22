{ ... }:
{
  programs.nixvim.plugins.mini.modules.align = {
    mappings = {
      start = "ga";
      start_with_preview = "gA";
    };
  };
}
