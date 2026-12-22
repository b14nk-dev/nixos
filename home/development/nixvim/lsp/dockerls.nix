{ ... }:
{
  programs.nixvim.lsp.servers.dockerls = {
    enable = true;
    config = {
      cmd = [
        "docker-langserver"
        "--stdio"
      ];
      filetypes = [ "dockerfile" ];
    };
  };
}
