{ pkgs, lib, ... }:
{
  programs.uv = {
    enable = true;
    python = {
      versions = [ "3" ];
      default = [ "3" ];
    };
  };

  home.packages = with pkgs; [
    (rust-bin.stable.latest.default.override {
      extensions = [ "rust-src" ];
    })
    rust-analyzer
  ];
}
