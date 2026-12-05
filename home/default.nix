{ username, ... }:

{
  imports = [
    ./shell.nix
    ./git.nix
    ./packages.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";

  programs.home-manager.enable = true;

  # Jangan ubah setelah pertama kali dipakai
  home.stateVersion = "26.11";
}
