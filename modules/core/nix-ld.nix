{ pkgs, ... }:

# Memungkinkan binary Linux generik (hasil unduhan ekstensi Zed/VS Code,
# language server, dll.) berjalan di NixOS. Memperbaiki error:
# "Could not start dynamically linked executable".
{
  programs.nix-ld = {
    enable = true;

    # Library umum yang sering dibutuhkan binary pihak ketiga.
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
      curl
      libxml2
      icu
      libsecret
      fuse3
    ];
  };
}
