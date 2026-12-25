{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>ff";
      action.__raw = ''
        function()
          require("mini.pick").builtin.files({
            tool = "rg",
            globs = { "!node_modules/**", "!dist/**", "!*.lock" },
          })
        end
      '';
      options.desc = "Mini File Picker";
    }
    {
      mode = "n";
      key = "<leader>fw";
      action.__raw = ''
        function()
          require("mini.pick").builtin.grep({
            pattern = vim.fn.expand("<cword>"),
            tool = "rg",
            globs = { "!node_modules/**", "!dist/**", "!*.lock" },
          })
        end
      '';
      options.desc = "Mini word search";
    }
    {
      mode = "n";
      key = "<leader>fh";
      action.__raw = ''
        function()
          require("mini.pick").builtin.help()
        end
      '';
      options.desc = "Mini help";
    }
    {
      mode = "n";
      key = "<leader>fb";
      action.__raw = ''
        function()
          require("mini.pick").builtin.buffers()
        end
      '';
      options.desc = "Search open buffers";
    }
  ];
}
