# Umbriel: wlroots compositor the Noctalia shell runs on.
{ pkgs, ... }:

{
  programs.umbriel = {
    enable = true;
    # doCheck=false: the colorimetry test pokes display hardware
    # and fails in the build sandbox; all compile targets succeed.
    package = pkgs.umbriel.overrideAttrs (old: { doCheck = false; });
  };
}
