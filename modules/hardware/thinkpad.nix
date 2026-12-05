{ ... }:

{
  hardware.trackpoint.enable = true;
  hardware.enableRedistributableFirmware = true;

  services.fstrim.enable = true; # SSD TRIM
  services.fwupd.enable = true;  # update firmware: fwupdmgr update

  # Sensor sidik jari (X1 Carbon Gen 9 mendukung; daftarkan jari lewat
  # KDE System Settings > Users > Configure Fingerprint Authentication)
  services.fprintd.enable = true;
}
