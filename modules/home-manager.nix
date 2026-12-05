{ username, gitName, gitEmail, ... }:

{
  home-manager = {
    useGlobalPkgs = true;       # pakai pkgs dari NixOS (termasuk allowUnfree)
    useUserPackages = true;     # paket user dipasang ke profil sistem
    backupFileExtension = "backup"; # file yang bentrok di-rename, bukan error

    extraSpecialArgs = { inherit username gitName gitEmail; };

    users.${username} = import ../home;
  };
}
