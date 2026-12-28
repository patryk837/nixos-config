# Luciole file manager from the Noctalia flake (cachix branch has
# prebuilt binaries). Do NOT add nixpkgs.follows to the luciole input
# in flake.nix - that would miss the binary cache.
{ config, pkgs, inputs, ... }:

{
  imports = [ inputs.luciole.nixosModules.default ];

  programs.luciole.enable = true;

  # GVfs: Trash + remote-folder backends (system D-Bus service)
  services.gvfs.enable = true;

  # preview helpers: video/audio, PDF, 7z
  environment.systemPackages = with pkgs; [
    ffmpeg
    poppler-utils
    p7zip
  ];

  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
}
