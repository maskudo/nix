{
  unstablePkgs,
  lib,
  config,
  ...
}:
{
  options.my.desktop.niri.enable = lib.mkOption {
    description = "Enables niri";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.niri.enable {
    my.desktop.wayland.enable = lib.mkDefault true;

    programs.niri = {
      enable = true;
      package = unstablePkgs.niri;
    };
  };
}
