{ ... }:
{
  programs.nixvim.lsp.servers.taplo = {
    enable = true;
    config = {
      cmd = [
        "taplo"
        "lsp"
        "stdio"
      ];
      filetypes = [ "toml" ];
    };
  };
}
