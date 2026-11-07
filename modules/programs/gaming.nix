{
  unstablePkgs,
  lib,
  config,
  ...
}:
{
  options = {
    my.gaming.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable gaming";
    };
  };

  config = lib.mkIf config.my.gaming.enable {
    hardware.xone.enable = true; # xbox controller

    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
    };

    services.input-remapper = {
      enable = true;
      enableUdevRules = true;
    };

    programs.gamescope.enable = true;
    programs.gamemode.enable = true;
    environment.systemPackages = with unstablePkgs; [
      mangohud
      (heroic.override {
        extraPkgs = pkgs: [
          pkgs.gamescope
        ];
      })
    ];
  };
}
