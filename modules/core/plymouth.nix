{ ... }:

# Boot splash ala Fedora: tanpa teks kernel, logo ThinkPad dari firmware (BGRT)
# lalu transisi mulus ke SDDM. Prompt password LUKS (kalau dipakai) tampil
# di dalam splash.
{
  boot.plymouth = {
    enable = true;
    theme = "bgrt"; # memakai logo Lenovo dari firmware UEFI
    # Theme lain: "spinner", "breeze" (KDE), atau paket tema tambahan
    # lewat boot.plymouth.themePackages.
  };

  # Sembunyikan log boot supaya splash tidak tertimpa teks
  boot.consoleLogLevel = 3;
  boot.kernelParams = [
    "quiet"
    "splash"
    "udev.log_level=3"
    "rd.systemd.show_status=false"
  ];

  # Menu boot disembunyikan; tahan tombol Space saat menyalakan untuk menampilkannya.
  boot.loader.timeout = 0;
}
