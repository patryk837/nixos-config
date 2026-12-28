# Login screen: exactly one greeter is active, chosen with
# neria.desktop.greeter. Every installed session (Plasma + Umbriel)
# stays selectable either way.
{ config, lib, ... }:

let
  cfg = config.neria.desktop;
in
{
  options.neria.desktop.greeter = lib.mkOption {
    type = lib.types.enum [ "sddm" "noctalia" ];
    default = "noctalia";
    description = "Which login screen: sddm or the Noctalia (greetd) greeter";
  };

  config = {
    services.displayManager.sddm.enable = lib.mkIf (cfg.greeter == "sddm") true;

    services.displayManager.noctalia-greeter = lib.mkIf (cfg.greeter == "noctalia") {
      enable = true;
      settings = {
        user.default = "neria";
        session.default = "Umbriel";
        cursor = {
          theme = "Adwaita";
          size = 24;
        };
        keyboard.layout = "us";
      };
    };
  };
}
