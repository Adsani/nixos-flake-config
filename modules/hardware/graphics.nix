{ pkgs, ... }:

{
  # Intel Iris Xe (Tiger Lake) pada X1 Carbon Gen 9
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver # VA-API untuk Gen 8+ (iHD)
      vpl-gpu-rt         # QuickSync via oneVPL
    ];
  };

  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
}
