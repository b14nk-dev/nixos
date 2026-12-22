{ ... }:
{
  programs.nixvim.plugins.mini.modules.move = {
    mappings = {
      left = "<Leader>mh";
      right = "<Leader>ml";
      down = "<Leader>mj";
      up = "<Leader>mk";
      line_left = "<Leader>mh";
      line_right = "<Leader>ml";
      line_down = "<Leader>mj";
      line_up = "<Leader>mk";
    };
    options.reindent_linewise = true;
  };
}
