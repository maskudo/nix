{ lib, config, ... }:
{
  services.copyq.enable = config.my.gui.enable;
}
