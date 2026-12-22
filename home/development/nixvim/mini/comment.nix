{ ... }:
{
  programs.nixvim.plugins.mini.modules.comment = {
    options = {
      ignore_blank_line = true;
      pad_comment_parts = true;
    };
  };
}
