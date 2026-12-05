{ ... }:

{
  # Plasma terintegrasi dengan power-profiles-daemon.
  # Jangan aktifkan TLP bersamaan dengan ini (konflik).
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # CPU Intel 11th gen
  services.thermald.enable = true;

  # Batas pengisian baterai bisa diatur lewat
  # KDE System Settings > Power Management (thinkpad_acpi).
}
