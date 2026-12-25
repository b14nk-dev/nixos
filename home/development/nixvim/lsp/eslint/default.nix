{ ... }:
{
  imports = [
    ./handlers.nix
    ./settings.nix
  ];

  programs.nixvim.lsp.servers.eslint = {
    enable = true;
    config = {
      cmd = [
        "vscode-eslint-language-server"
        "--stdio"
      ];
      filetypes = [
        "javascript"
        "javascriptreact"
        "typescript"
        "typescriptreact"
        "vue"
        "svelte"
        "astro"
      ];
      workspace_required = true;
      root_markers = [
        "eslint.config.js"
        "eslint.config.mjs"
        "eslint.config.cjs"
        "eslint.config.ts"
        "eslint.config.mts"
        "eslint.config.cts"
        ".eslintrc"
        ".eslintrc.json"
        ".eslintrc.js"
        "package.json"
        ".git"
      ];
      before_init.__raw = builtins.readFile ./init.lua;
    };
  };
}
