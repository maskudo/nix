{
  pkgs,
  lib,
  config,
  ...
}:
{
  imports = [ ../sddm-avatar.nix ];

  options.my.desktop.i3.enable = lib.mkOption {
    description = "Enables i3wm";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.i3.enable {
    my.desktop.x11.enable = lib.mkDefault true;

    nixpkgs.config = {
      packageOverrides = pkgs: {
        rofi = pkgs.rofi.override {
          plugins = [
            pkgs.rofi-emoji
            pkgs.rofi-calc
          ];
        };
      };
    };

    security.pam.services.i3lock.enable = true;
    services.xserver = {
      desktopManager.xterm.enable = false;
      excludePackages = [ pkgs.xterm ];
      enable = true;
      xkb.layout = "us";
      xkb.variant = "";
      xkb.options = "caps:escape_shifted_capslock";
      windowManager.i3.enable = true;
    };
  };
}
