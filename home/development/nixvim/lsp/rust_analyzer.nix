{ ... }:
{
  programs.nixvim.lsp.servers.rust_analyzer = {
    enable = true;
    config = {
      cmd = [ "rust-analyzer" ];
      filetypes = [ "rust" ];
      root_markers = [
        "Cargo.toml"
        "rust-project.json"
        ".git"
      ];
      settings."rust-analyzer" = {
        cargo.allFeatures = true;
        check.command = "clippy";
        procMacro.enable = true;
      };
    };
  };
}
