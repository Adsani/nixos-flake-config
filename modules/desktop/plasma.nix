{ pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.displayManager.defaultSession = "plasma";

  # Buang aplikasi KDE yang jarang dipakai (opsional)
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    khelpcenter
  ];

  environment.systemPackages = with pkgs.kdePackages; [
    kate
    kcalc
    kamoso
  ];

  programs.partition-manager.enable = true;
  programs.kdeconnect.enable = true; # otomatis buka port firewall
}
