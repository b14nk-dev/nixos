{ ... }:
{
  programs.nixvim.plugins.mini.modules.trailspace = {
    only_in_normal_buffers = true;
  };
}
