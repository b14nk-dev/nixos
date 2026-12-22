{ ... }:
{
  programs.nixvim.lsp.servers.tailwindcss = {
    enable = true;
    config = {
      cmd = [
        "tailwindcss-language-server"
        "--stdio"
      ];
      filetypes = [
        "css"
        "scss"
        "html"
        "javascript"
        "javascriptreact"
        "typescript"
        "typescriptreact"
        "vue"
        "svelte"
      ];
      root_markers = [
        "tailwind.config.js"
        "tailwind.config.ts"
        "package.json"
        ".git"
      ];
    };
  };
}
