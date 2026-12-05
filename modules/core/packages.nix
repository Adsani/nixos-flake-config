{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
    htop
    fastfetch
    pciutils
    usbutils
    libreoffice-qt
    zed-editor
    nil
    nixd
    protonplus
    btop
    vesktop
    easyeffects
    mpv
    telegram-desktop
    brave
  ];

  programs.steam = {
    enable = true;
  };

  services.flatpak.enable = true;
  programs.firefox.enable = true;
  programs.virt-manager.enable = true;

  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
  };
}
