{ ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];
  # my.nfs-server.enable = true;
  my.gui.enable = false;
  my.k3s.enable = true;

  networking.interfaces.enp1s0.wakeOnLan.enable = true;

}
