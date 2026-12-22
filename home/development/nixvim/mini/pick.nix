{ ... }:
{
  programs.nixvim.plugins.mini.modules.pick = {
    window = {
      config = {
        __raw = ''
          function()
            local height = math.floor(vim.o.lines * 0.5)
            local width = math.floor(vim.o.columns * 0.5)
            return {
              relative = "editor",
              anchor = "NW",
              row = math.floor((vim.o.lines - height) / 2 - 1),
              col = math.floor((vim.o.columns - width) / 2),
              width = width,
              height = height,
              border = "rounded",
            }
          end
        '';
      };
      prompt_prefix = "󰍉: ";
    };
  };
}
