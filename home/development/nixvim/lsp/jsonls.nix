{ ... }:
{
  programs.nixvim.lsp.servers.jsonls = {
    enable = true;
    config = {
      cmd = [
        "vscode-json-language-server"
        "--stdio"
      ];
      filetypes = [
        "json"
        "jsonc"
      ];
    };
  };
}
