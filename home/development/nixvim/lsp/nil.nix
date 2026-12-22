{ ... }:
{
  programs.nixvim.lsp.servers.nil = {
    enable = true;
    config = {
      cmd = [ "nil" ];
      filetypes = [ "nix" ];
    };
  };
}
