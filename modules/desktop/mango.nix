{
  lib,
  config,
  inputs,
  ...
}:
{
  imports = [ inputs.mango.nixosModules.mango ];

  options.my.desktop.mango.enable = lib.mkOption {
    description = "Enables mango";
    default = false;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.desktop.mango.enable {
    my.desktop.wayland.enable = lib.mkDefault true;

    programs.mango = {
      enable = true;
      addLoginEntry = true;
    };
    services.displayManager.defaultSession = "mango";
  };
}
