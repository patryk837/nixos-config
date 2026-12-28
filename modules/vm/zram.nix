# Compressed swap as an OOM safety net (KDE + builds once exceeded RAM).
{ ... }:

{
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
  boot.kernel.sysctl."vm.swappiness" = 100;
}