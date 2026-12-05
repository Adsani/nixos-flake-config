{
  description = "NixOS 26.11 - ThinkPad X1 Carbon Gen 9 + KDE Plasma 6";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, nixos-hardware, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";
      username = "danny";               # <-- ganti dengan username kamu
      gitName = "Achmad Danny Kurniawan";           # <-- ganti
      gitEmail = "donatepic67@gmail.com";    # <-- ganti
    in
    {
      nixosConfigurations.x1carbon = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs username gitName gitEmail; };
        modules = [
          # Profil hardware ThinkPad X1 Carbon Gen 9
          nixos-hardware.nixosModules.lenovo-thinkpad-x1-9th-gen

          # Home Manager sebagai modul NixOS
          home-manager.nixosModules.home-manager

          ./hosts/x1carbon
        ];
      };
    };
}
