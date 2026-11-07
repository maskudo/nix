{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix
  ];

  my.desktop.i3.enable = true;
  my.desktop.hyprland.enable = false;
  my.desktop.sway.enable = false;
  my.desktop.niri.enable = false;
  my.desktop.mango.enable = true;
  my.power.enable = false;
  my.tlp.enable = false;
  my.ryzenadj.enable = true;
  my.gaming.enable = true;
  my.nfs-client.enable = true;

  services.xserver.videoDrivers = [
    "nvidia"
    "amdgpu"
  ];
  environment.variables = {
    MONITOR1 = "eDP";
    MONITOR2 = "HDMI-1-0";
    BATTERY = "BAT0";
    ADAPTER = "ACAD";
  };
}
