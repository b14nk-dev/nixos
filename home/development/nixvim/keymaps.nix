{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "x";
      key = "p";
      action = "\"_dp";
      options.desc = "Paste over selection without losing yanked text";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>d";
      action = "\"_d";
      options.desc = "Delete without yanking";
    }
    {
      mode = "n";
      key = "<leader>w";
      action = "<cmd>write<cr>";
      options.silent = true;
      options.desc = "Save buffer";
    }
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohl<CR>";
      options.silent = true;
      options.desc = "Clear search highlighting";
    }
    {
      mode = "v";
      key = "J";
      action = ":m '>+1<CR>gv=gv";
      options.desc = "Move lines down";
    }
    {
      mode = "v";
      key = "K";
      action = ":m '<-2<CR>gv=gv";
      options.desc = "Move lines up";
    }
    {
      mode = "v";
      key = "<";
      action = "<gv";
      options.desc = "Unindent and keep selection";
    }
    {
      mode = "v";
      key = ">";
      action = ">gv";
      options.desc = "Indent and keep selection";
    }
    {
      mode = "n";
      key = "J";
      action = "mzJ`z";
      options.desc = "Join lines without moving cursor";
    }
    {
      mode = "n";
      key = "<C-d>";
      action = "<C-d>zz";
      options.desc = "Half page down centered";
    }
    {
      mode = "n";
      key = "<C-u>";
      action = "<C-u>zz";
      options.desc = "Half page up centered";
    }
    {
      mode = "n";
      key = "n";
      action = "nzzzv";
      options.desc = "Next search result centered";
    }
    {
      mode = "n";
      key = "N";
      action = "Nzzzv";
      options.desc = "Previous search result centered";
    }
    {
      mode = "n";
      key = "<leader>s";
      action = ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>";
      options.desc = "Replace word under cursor";
    }
    {
      mode = "n";
      key = "<leader>x";
      action = "<cmd>!chmod +x %<CR>";
      options.silent = true;
      options.desc = "Make file executable";
    }
    {
      mode = "n";
      key = "<leader>re";
      action = "<cmd>restart<CR>";
      options.desc = "Restart Neovim";
    }
    {
      mode = "n";
      key = "gd";
      action = "<cmd>lua vim.lsp.buf.definition()<cr>";
      options.silent = true;
      options.desc = "Go to definition";
    }
    {
      mode = "n";
      key = "<leader>bf";
      action = "<cmd>lua vim.lsp.buf.format()<cr>";
      options.silent = true;
      options.desc = "Format buffer";
    }
    {
      mode = "n";
      key = "<leader>dl";
      action = "<cmd>lua vim.diagnostic.open_float()<cr>";
      options.desc = "Show diagnostic";
    }
    {
      mode = "n";
      key = "<leader>q";
      action = "<cmd>q<cr>";
      options.silent = true;
      options.desc = "Exit";
    }
    {
      mode = "n";
      key = "<leader>dd";
      action.__raw = ''
        function()
          vim.diagnostic.setqflist()
          vim.cmd("copen")
        end
      '';
      options.desc = "Diagnostics";
    }
    {
      mode = "i";
      key = "<Tab>";
      action.__raw = ''
        function()
          return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
        end
      '';
      options.expr = true;
      options.silent = true;
      options.desc = "Next completion item";
    }
    {
      mode = "i";
      key = "<S-Tab>";
      action.__raw = ''
        function()
          return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
        end
      '';
      options.expr = true;
      options.silent = true;
      options.desc = "Previous completion item";
    }
    {
      mode = "i";
      key = "<C-space>";
      action.__raw = ''
        function()
          vim.lsp.completion.get()
        end
      '';
      options.silent = true;
      options.desc = "Trigger LSP completion";
    }
    {
      mode = "i";
      key = "<CR>";
      action.__raw = ''
        function()
          if vim.fn.pumvisible() == 1 then
            return "<C-y>"
          else
            return "<CR>"
          end
        end
      '';
      options.expr = true;
      options.silent = true;
      options.desc = "Select the completion item";
    }
    {
      mode = [
        "i"
        "n"
      ];
      key = "<C-CR>";
      action = "<Esc>o";
      options.silent = true;
      options.desc = "New line below";
    }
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
