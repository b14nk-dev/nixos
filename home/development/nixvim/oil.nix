{ ... }:
{
  programs.nixvim.plugins.oil = {
    enable = true;
    settings = {
      float = {
        padding = 2;
        max_width = 0.8;
        max_height = 0.7;
        border = "rounded";
        win_options.winblend = 0;
      };
      keymaps = {
        __raw = ''
          {
            ["q"] = { "actions.close", mode = "n" },
          }
        '';
      };
    };
  };
}
