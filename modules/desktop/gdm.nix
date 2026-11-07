{
  lib,
  config,
  ...
}:
{
  services.displayManager = lib.mkIf (config.my.desktop.wayland.enable || config.my.desktop.x11.enable) {
    gdm.enable = true;
  };
  security.pam.services.gdm.enableGnomeKeyring = true;
}
