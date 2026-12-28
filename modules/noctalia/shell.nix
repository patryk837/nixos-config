# Noctalia shell: bar, launcher, control center, lock screen.
{ config, ... }:

{
  # link merged session .desktop files (Plasma + Umbriel) into the profile
  environment.systemPackages = [
    config.services.displayManager.sessionData.desktops
  ];

  programs.noctalia = {
    enable = true;
    # NetworkManager/Bluetooth/UPower: what Noctalia's integrations use
    recommendedServices.enable = true;
  };
}
