# Neovim: enable it, plugin set, init lua, and the nixos-cfg shortcut.
# Imported from modules/home.nix into the home-manager config.
{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = [
      (pkgs.vimUtils.buildVimPlugin {
        pname = "nvim-tree.lua";
        version = "2026-12-27";
        src = pkgs.fetchFromGitHub {
          owner = "nvim-tree";
          repo = "nvim-tree.lua";
          rev = "db38ab66edea53ca56d85e462b661d889973d607";
          hash = "sha256-aqdS3gHyrkKSibvYwDNWTUcjGa9Et2SB0g6ExUr5BQ0=";
        };
        dependencies = [ pkgs.vimPlugins.nvim-web-devicons ];
      })
    ];

    initLua = builtins.readFile ./init.lua;
  };

  # `nixos-cfg`: neovim rooted at /etc/nixos with the sidebar open
  home.packages = [
    (pkgs.writeShellScriptBin "nixos-cfg" ''
      cd /etc/nixos || exit 1
      exec ${config.programs.neovim.finalPackage}/bin/nvim "$@"
    '')
  ];
}
