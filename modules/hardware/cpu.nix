{ ... }:

{
  # Matikan Intel Turbo Boost (suhu lebih rendah, baterai lebih awet)
  systemd.tmpfiles.rules = [
    "w /sys/devices/system/cpu/intel_pstate/max_perf_pct - - - - 57"
  ];
}
