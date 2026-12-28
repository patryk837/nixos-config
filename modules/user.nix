# User configuration — extracted from configuration.nix for modularity.
{ config, pkgs, lib, ... }:

{
  users.users."neria" = {
    isNormalUser = true;
    description = "neria";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };
}
