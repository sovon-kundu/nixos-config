{ config, lib, pkgs, ... }:

{
  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = false;

  # SDDM
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true; 

  services.udisks2.enable = true;
  services.gvfs.enable = true;

  services.dbus.enable = true;

  # Enable CUPS printing
  # services.printing.enable = true;

  # Enable OpenSSH daemon
  # services.openssh.enable = true;

  # Enable MTR
  # programs.mtr.enable = true;

  # GnuPG agent
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Copy configuration to the resulting system
  # system.copySystemConfiguration = true;
}
