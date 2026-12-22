{ ... }:
{
  programs.nixvim.plugins.mini.modules.jump2d = {
    allowed_lines.blank = false;
    allowed_windows = {
      current = true;
      not_current = false;
    };
    view.n_steps_ahead = 1;
  };
}
