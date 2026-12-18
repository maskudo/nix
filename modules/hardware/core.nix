{
  pkgs,
  lib,
  config,
  ...
}:
let
  gui = config.my.gui.enable;
in
{
  services = {
    system76-scheduler.enable = true;
    dbus.packages = [ pkgs.dconf ];
    logind = {
      settings.Login = {
        HandlePowerKey = "ignore";
        HandleLidSwitch = "ignore";
        HandleLidSwitchExternalPower = "ignore";
        HandleLidSwitchDocked = "ignore";
      };
    };
    locate = {
      enable = true;
      package = pkgs.plocate;
    };

    openssh.enable = true;

    # automount usb drives
    udev.extraRules = ''
      ACTION=="add", SUBSYSTEMS=="usb", SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="filesystem", RUN{program}+="${pkgs.systemd}/bin/systemd-mount --no-block --automount=yes --collect $devnode /media"
    '';

    # udev monitor daemon — watches for hotplugged removable drives and
    # triggers auto-mount so they show up in file managers without manual action.
    devmon.enable = gui;

    # GNOME Virtual File System — backs the trash:// / mtp:// / smb:// URIs
    # that file managers use to browse phones (MTP), network shares, and the
    # desktop trash. Without it, Nautilus/PCManFM can't open those.
    gvfs.enable = gui;

    # D-Bus service that lets unprivileged desktop users mount/unmount disks.
    # The "mount this USB stick" button in any file manager calls into udisks2.
    udisks2.enable = gui;

    # Thumbnail generator (images, video, PDFs). File managers call it to
    # populate preview icons; nothing else uses it.
    tumbler.enable = gui;

    printing.enable = false;

    # GTK bluetooth tray applet — pairs/manages BT devices from the desktop.
    blueman.enable = gui;

  };

  hardware = {
    graphics.enable = true;
    graphics.enable32Bit = true;
    bluetooth.enable = gui; # enables support for Bluetooth
    bluetooth.powerOnBoot = gui; # powers up the default Bluetooth controller on boot
    enableAllFirmware = true;
    acpilight.enable = gui; # xbacklight-compatible display brightness control
    uinput.enable = true;
  };

  zramSwap.enable = true;
}
