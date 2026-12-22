{ ... }:
{
  programs.nixvim.plugins.mini.modules.indentscope = {
    draw = {
      animation = {
        __raw = ''require("mini.indentscope").gen_animation.none()'';
      };
      delay = 50;
    };
    mappings = {
      object_scope = "";
      object_scope_with_border = "";
      goto_top = "[i";
      goto_bottom = "]i";
    };
    options.n_lines = 200;
    symbol = "╎";
  };
}
