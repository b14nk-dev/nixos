{ ... }:
{
  programs.nixvim.lsp.servers.ts_ls = {
    enable = true;
    config = {
      cmd = [
        "typescript-language-server"
        "--stdio"
      ];
      filetypes = [
        "javascript"
        "javascriptreact"
        "typescript"
        "typescriptreact"
      ];
      # Angular workspaces are served by `angularls` (which comes with its own
      # TypeScript support); attaching ts_ls there only duplicates every
      # completion and diagnostic.
      root_dir.__raw = ''
        function(bufnr, on_dir)
          if vim.fs.root(bufnr, "angular.json") ~= nil then
            return
          end

          local root = vim.fs.root(bufnr, { "package.json", "tsconfig.json", "jsconfig.json", ".git" })
          if root ~= nil then
            on_dir(root)
          end
        end
      '';
    };
  };
}
