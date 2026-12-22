{ ... }:
{
  programs.nixvim = {
    autoGroups = {
      highlight_yank = { };
      RestoreCursorPosition = { };
      CheckExternalChanges = { };
  MiniTrailspaceOnSave = { };

    };

    autoCmd = [
      {
        event = "TextYankPost";
        group = "highlight_yank";
        pattern = "*";
        desc = "highlight selection on yank";
        callback.__raw = ''
          function()
            vim.highlight.on_yank({ timeout = 200, visual = true})
          end
        '';
      }
      {
        event = "BufReadPost";
        group = "RestoreCursorPosition";
        callback.__raw = ''
          function(args)
            local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
            local line_count = vim.api.nvim_buf_line_count(args.buf)
            if mark[1] > 0 and mark[1] <= line_count then
              vim.api.nvim_win_set_cursor(0, mark)
              vim.schedule(function()
                vim.cmd("normal! zz")
              end)
            end
          end
        '';
      }
      {
        event = [
          "FocusGained"
          "BufEnter"
        ];
        group = "CheckExternalChanges";
        command = "checktime";
      }

       {
        event = "BufWritePre";
        group = "MiniTrailspaceOnSave";
        callback.__raw = ''
          function(args)
            local bufnr = args.buf
            if vim.bo[bufnr].modifiable and vim.bo[bufnr].buftype == "" then
              require("mini.trailspace").trim()
            end
          end
        '';
      }

    ];
  };
}
