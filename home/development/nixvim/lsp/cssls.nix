{ ... }:
{
  programs.nixvim.lsp.servers.cssls = {
    enable = true;
    config = {
      cmd = [
        "vscode-css-language-server"
        "--stdio"
      ];
      filetypes = [
        "css"
        "scss"
        "less"
      ];
    };
  };
}
