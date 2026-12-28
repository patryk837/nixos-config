# Per-user config via home-manager (only when built through the flake).
{ config, pkgs, lib, inputs, ... }:

{
  imports = [ inputs.home-manager.nixosModules.default ];

  home-manager.users.neria = {
    imports = [ ./customisation/neovim/home.nix ];

    home.stateVersion = "26.11";

    # autostart the Noctalia shell + kitty with the Umbriel session
    xdg.configFile."umbriel/config.toml".text = ''
[general]
autostart = [ "noctalia", "kitty" ]
'';

    # kitty: Caskaydia Cove + Pastel Powerline palette (matches starship/fastfetch)
    xdg.configFile."kitty/kitty.conf".text = ''
font_family      CaskaydiaCove Nerd Font
bold_font        auto
italic_font      auto
bold_italic_font auto
font_size        14.0

scrollback_lines 10000
enable_shell_integration yes

foreground #e4e4e7
background #000000

color0 #26233a
color8 #4c4664
color1 #DA627D
color9 #e88a9c
color2 #86bbd8
color10 #a8d3e8
color3 #FCA17D
color11 #fdc9a8
color4 #06969A
color12 #3ab7bb
color5 #9A348E
color13 #c06cb4
color6 #86BBD8
color14 #b3d7ec
color7 #c9c7d8
color15 #f2f0f7
'';

    # generate the starship preset at build time
    xdg.configFile."starship.toml".source =
      pkgs.runCommandLocal "starship-pastel-powerline" { } ''
        ${pkgs.starship}/bin/starship preset pastel-powerline > $out
      '';

    xdg.configFile."fastfetch/config.jsonc".text = ''
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
  "logo": {
    "padding": { "top": 1, "left": 2 }
  },
  "modules": [
    { "type": "title" },
    { "type": "separator" },
    { "type": "os", "keyColor": "#DA627D" },
    { "type": "host", "keyColor": "#DA627D" },
    { "type": "kernel", "keyColor": "#DA627D" },
    { "type": "uptime", "keyColor": "#DA627D" },
    { "type": "packages", "keyColor": "#FCA17D" },
    { "type": "shell", "keyColor": "#FCA17D" },
    { "type": "display", "keyColor": "#86BBD8" },
    { "type": "disk", "keyColor": "#86BBD8" },
    { "type": "cpu", "keyColor": "#06969A" },
    { "type": "gpu", "keyColor": "#06969A" },
    { "type": "battery", "keyColor": "#33658A" },
    "colors"
  ],
  "color": {
    "separator": "<fancy> #33658A"
  }
}
'';
  };
}
