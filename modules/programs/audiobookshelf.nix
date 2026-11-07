{ lib, config, ... }:
let
  service = "audiobookshelf";
  cfg = config.my.${service};
in
{
  options = {
    my.${service} = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Enable audiobookshelf";
      };
    };
  };
  config = lib.mkIf cfg.enable {
    services.audiobookshelf = {
      enable = true;
      openFirewall = true;
      port = 8113;
      host = "0.0.0.0";
    };
    systemd.tmpfiles.rules = [
      "a+ /mnt - - - - u:audiobookshelf:--x"
    ];
  };
}
