{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.my.desktop.x11.enable = lib.mkOption {
    description = "Install shared x11 session packages";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.x11.enable {
    environment.systemPackages = with pkgs; [
      betterlockscreen
      picom
      polybarFull
    ];
  };
}
