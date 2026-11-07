{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.my.desktop.wayland.enable = lib.mkOption {
    description = "Install shared wayland session packages";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.wayland.enable {
    security.pam.services.hyprlock.enable = true;

    environment.systemPackages = with pkgs; [
      awww
      bemoji
      cliphist
      foot
      hyprlock
      hyprmagnifier
      hyprpicker
      hyprshot
      kanshi
      swappy
      waybar
      wl-clipboard
      wl-clipboard-x11
      wl-mirror
      wlr-randr
      wlr-which-key
      wlsunset
      xwayland-satellite
    ];
  };
}
