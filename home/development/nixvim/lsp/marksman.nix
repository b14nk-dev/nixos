{ ... }:
{
  programs.nixvim.lsp.servers.marksman = {
    enable = true;
    config = {
      cmd = [
        "marksman"
        "server"
      ];
      filetypes = [ "markdown" ];
    };
  };
}
