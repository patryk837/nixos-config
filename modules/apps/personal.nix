{ pkgs, lib, inputs ? { }, ... }:

let
  # Helium only resolves when built via the flake; plain rebuilds skip it
  heliumPkg =
    if inputs ? helium
    then inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    else null;
in
{
  environment.systemPackages = with pkgs; [
    git
    fastfetch
    btop
    kitty
    zed-editor
  ] ++ lib.optional (heliumPkg != null) heliumPkg;
}
