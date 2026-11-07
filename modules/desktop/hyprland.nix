{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.my.desktop.hyprland.enable = lib.mkOption {
    description = "Enables hyprland";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.hyprland.enable {
    my.desktop.wayland.enable = lib.mkDefault true;

    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    environment.systemPackages = with pkgs; [
      pyprland
    ];
  };
}
