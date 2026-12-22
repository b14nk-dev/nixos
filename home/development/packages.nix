{ pkgs, lib, ... }:
{
  home.activation.rustupInit = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ${pkgs.rustup}/bin/rustup toolchain install stable --no-self-update || true
    ${pkgs.rustup}/bin/rustup default stable || true
    ${pkgs.rustup}/bin/rustup component add rust-analyzer rustfmt clippy || true
  '';

  programs.uv = {
    enable = true;
    python = {
      versions = [ "3" ];
      default = [ "3" ];
    };
  };

  home.packages = with pkgs; [
    rustup
  ];
}
