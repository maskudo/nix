{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.my.gui.enable = lib.mkOption {
    description = "Enable GUI apps and desktop stack";
    default = true;
    type = lib.types.bool;
  };

  config = lib.mkIf config.my.gui.enable {
    environment.sessionVariables.GTK_CSD = "0"; # disable client side window decorations

    services.libinput = {
      enable = true;
      touchpad = {
        tapping = true;
        naturalScrolling = true;
        middleEmulation = false;
        disableWhileTyping = true;
      };
      mouse = {
        naturalScrolling = false;
        middleEmulation = false;
      };
    };

    environment.systemPackages = with pkgs; [
      rofi
      dunst
    ];
  };
}
