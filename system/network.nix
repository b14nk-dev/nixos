{ ... }:
{
  networking.hostName = "nixos-btw";
  networking.networkmanager.enable = true;
  networking.modemmanager.enable = false;

  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";
}
