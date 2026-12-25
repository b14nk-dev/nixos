{ lib, rust-overlay, ... }:
{
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "obsidian"
  ];

  nixpkgs.overlays = [
    rust-overlay.overlays.default
    (import ../packages/overlay.nix)
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
    persistent = true;
    randomizedDelaySec = "30min";
  };

  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };

  programs.nix-ld.enable = true;
}
