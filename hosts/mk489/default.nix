{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./nvidia.nix
  ];
  my.desktop.i3.enable = false;
  my.desktop.hyprland.enable = false;
  my.desktop.mango.enable = true;
  my.gaming.enable = true;
  my.power.enable = true;
  my.proxmox.enable = false;
  my.nfs-server.enable = true;
  my.k3s.enable = true;
  my.audiobookshelf.enable = true;

  networking.bridges = {
    "vmbr0" = {
      interfaces = [ "enp4s0f1" ];
    };
  };
  networking.interfaces.vmbr0 = {
    ipv4.addresses = [
      {
        address = "192.168.1.67";
        prefixLength = 24;
      }
    ];
  };
  networking.interfaces.enp4s0f1.wakeOnLan.enable = true;
  networking.firewall = {
    allowedUDPPorts = [ 9 ];
  };

  environment.variables = {
    MONITOR1 = "eDP1";
    MONITOR2 = "HDMI1";
    BATTERY = "BAT1";
    ADAPTER = "ADP1";
  };
}
