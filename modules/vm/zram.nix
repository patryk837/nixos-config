# Compressed in-memory swap (zram).
# This VM has ~3.8 GiB of RAM; zram prevents OOM kills under load.
{ ... }:

{
  config = {
    zramSwap = {
      enable = true;
      memoryPercent = 50;
    };

    boot.kernel.sysctl."vm.swappiness" = 100;
  };
}
