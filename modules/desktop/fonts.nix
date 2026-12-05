{ pkgs, ... }:

# Rendering font ala Fedora: hinting "slight", antialias, subpixel RGB,
# font Noto/DejaVu/Liberation sebagai default, plus fallback emoji dan CJK.
{
  fonts = {
    enableDefaultPackages = true;
    fontDir.enable = true;

    packages = with pkgs; [
      noto-fonts            # Noto Sans / Serif (default UI)
      noto-fonts-cjk-sans   # Tiongkok, Jepang, Korea
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      dejavu_fonts          # DejaVu Sans Mono & fallback
      liberation_ttf        # kompatibel metrik dengan Arial/Times/Courier
      inter                 # alternatif UI modern
      jetbrains-mono        # coding
      nerd-fonts.symbols-only # ikon untuk terminal/starship
    ];

    fontconfig = {
      enable = true;
      antialias = true;

      # Fedora memakai hintslight + subpixel RGB
      hinting = {
        enable = true;
        style = "slight";
      };
      subpixel = {
        rgba = "rgb";          # panel X1 Carbon Gen 9 berurutan RGB
        lcdfilter = "default";
      };

      defaultFonts = {
        sansSerif = [ "Noto Sans" "Liberation Sans" ];
        serif = [ "Noto Serif" "Liberation Serif" ];
        monospace = [ "DejaVu Sans Mono" "Noto Sans Mono" "Symbols Nerd Font" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };
}
