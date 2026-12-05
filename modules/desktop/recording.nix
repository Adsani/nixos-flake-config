{ pkgs, ... }:

# GPU Screen Recorder: rekam layar memakai encoder GPU (VA-API di Intel Iris Xe),
# jadi hampir tidak membebani CPU.
{
  programs.gpu-screen-recorder = {
    enable = true;     # memasang wrapper dengan izin capture layar (KMS)
    ui.enable = true;  # overlay ala ShadowPlay (gpu-screen-recorder-ui)
  };

  environment.systemPackages = with pkgs; [
    gpu-screen-recorder-gtk # antarmuka GTK lama, berguna sebagai cadangan
  ];
}
