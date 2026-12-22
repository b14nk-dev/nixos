{ ... }:
{
  programs.nixvim.lsp.servers.html = {
    enable = true;
    config = {
      cmd = [
        "vscode-html-language-server"
        "--stdio"
      ];
      filetypes = [
        "html"
        "htmldjango"
      ];
      # Angular templates are handled by `angularls` (which understands the
      # component bindings); running both on the same buffer duplicates
      # completions and diagnostics.
      root_dir.__raw = ''
        function(bufnr, on_dir)
          if vim.fs.root(bufnr, "angular.json") ~= nil then
            return
          end

          local root = vim.fs.root(bufnr, { "package.json", ".git" })
          if root ~= nil then
            on_dir(root)
          end
        end
      '';
    };
  };
}
