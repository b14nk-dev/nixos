{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    curl
    keyd
    pciutils
    usbutils
  ];
}
