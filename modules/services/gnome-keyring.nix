{ lib, config, ... }:
{
  services.gnome.gnome-keyring.enable = config.my.gui.enable;
}
