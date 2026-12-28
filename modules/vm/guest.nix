# Host integration for the UTM/QEMU VM: clipboard sharing, resolution
# scaling, graceful shutdown/suspend, snapshot-safe disk freezes.
{ ... }:

{
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;

  # the qemu-guest-agent unit has no [Install] section
  systemd.services.qemu-guest-agent.wantedBy = [ "multi-user.target" ];
}
