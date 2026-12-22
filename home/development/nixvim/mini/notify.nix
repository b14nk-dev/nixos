{ ... }:
{
  programs.nixvim = {
    plugins.mini.modules.notify = {
      # LSP progress (indexing, linting, ...) is status, not a problem.
      lsp_progress.enable = false;
      content.format = {
        __raw = ''
          function(notif)
            return notif.msg
          end
        '';
      };
    };

    # Neovim passes language-server messages through `vim.notify` as
    # "LSP[client] ...". Those are routine lint/diagnostic feedback, so drop them
    # from the popup. Real problems (config errors, broken plugins, updates) still
    # come through.
    extraConfigLua = ''
      local notify = vim.notify
      vim.notify = function(msg, level, opts)
        if type(msg) == "string" and msg:match("^LSP%[") then
          return
        end

        return notify(msg, level, opts)
      end
    '';
  };
}
