{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "<leader>j";
      action.__raw = ''
        function()
          local MiniJump2d = require("mini.jump2d")
          MiniJump2d.start(MiniJump2d.builtin_opts.word_start)
        end
      '';
      options.silent = true;
      options.desc = "Jump to visible word";
    }
    {
      mode = "n";
      key = "<leader>tw";
      action.__raw = ''
        function()
          require("mini.trailspace").trim()
        end
      '';
      options.silent = true;
      options.desc = "Trim trailing whitespace";
    }
    {
      mode = "n";
      key = "<leader>tW";
      action.__raw = ''
        function()
          require("mini.trailspace").trim_last_lines()
        end
      '';
      options.silent = true;
      options.desc = "Trim trailing empty lines";
    }
  ];
}
