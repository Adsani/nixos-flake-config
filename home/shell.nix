{ ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "ls -lah";
      ".." = "cd ..";
      # Rebuild sistem dari folder config (jalankan dari dalam folder flake)
      nrs = "sudo nixos-rebuild switch --flake .#x1carbon";
      nrt = "sudo nixos-rebuild test --flake .#x1carbon";
    };
  };

  programs.starship.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fzf.enable = true;
}
