{ ... }:

{
  imports = [
    # Buat dengan: nixos-generate-config --show-hardware-config > hardware-configuration.nix
    ./hardware-configuration.nix

    ../../modules/core
    ../../modules/desktop
    ../../modules/hardware
    ../../modules/home-manager.nix
  ];

  networking.hostName = "ThinkPadNixOS";

  # Jangan ubah setelah instalasi pertama
  system.stateVersion = "26.11";
}
