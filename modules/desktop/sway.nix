{
  lib,
  config,
  ...
}:
{
  options.my.desktop.sway.enable = lib.mkOption {
    description = "Enables sway";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.sway.enable {
    my.desktop.wayland.enable = lib.mkDefault true;

    programs.sway = {
      enable = true;
      xwayland.enable = true;
      extraOptions = [ "--unsupported-gpu" ];
      wrapperFeatures.gtk = true;
    };
  };
}
