{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>e";
      action.__raw = ''
        function()
          require("oil").toggle_float()
        end
      '';
      options.desc = "File Explorer";
    }
    {
      mode = "n";
      key = "<leader>ll";
      action.__raw = ''
        function()
          require("lint").try_lint()
        end
      '';
      options.silent = true;
      options.desc = "Run linter";
    }
    {
      mode = "n";
      key = "<leader>c";
      action.__raw = ''
        function()
          require("mini.bufremove").delete(0)
        end
      '';
      options.silent = true;
      options.desc = "Close current buffer";
    }
    {
      mode = "n";
      key = "<leader>xx";
      action.__raw = ''
        function()
          require("mini.extra").pickers.diagnostic()
        end
      '';
      options.desc = "Mini Picker Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>pk";
      action.__raw = ''
        function()
          require("mini.extra").pickers.keymaps()
        end
      '';
      options.desc = "Search keymaps";
    }
  ];
}
