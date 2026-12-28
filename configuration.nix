{ config, pkgs, lib, inputs ? { }, ... }:

{
  imports =
    [ ./hardware-configuration.nix

      ./modules/zsh.nix
      ./modules/apps/personal.nix
      ./modules/vm/guest.nix
      ./modules/vm/zram.nix
      ./modules/noctalia
    ] ++ lib.optionals (inputs ? home-manager) [ ./modules/home.nix ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Static IP so `ssh nixvm` from the Mac keeps working.
  # If the LAN subnet ever changes, update the address here and
  # HostName in ~/.ssh/config on the Mac.
  networking.networkmanager.ensureProfiles.profiles.nixvm-static = {
    connection = {
      id = "nixvm-static";
      type = "802-3-ethernet";
      interface-name = "enp0s1";
      autoconnect = "true";
      # beats the DHCP "Wired connection 1" profile that came with the install
      autoconnect-priority = "100";
    };
    ipv4 = {
      method = "manual";
      # address/prefix,gateway
      address1 = "192.168.0.222/24,192.168.0.1";
      dns = "192.168.0.1";
    };
    ipv6.method = "auto";
  };

  services.openssh.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];

  # Locale & time
  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  # Desktop (X11 libs still used by parts of Plasma; sessions are Wayland)
  services.xserver.enable = true;
  services.xserver.xkb.layout = "us";
  services.desktopManager.plasma6.enable = true;

  # Sound & printing
  services.printing.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User
  users.users."neria" = {
    isNormalUser = true;
    description = "neria";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  programs.firefox.enable = true;

  # Nix
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.11";
}
