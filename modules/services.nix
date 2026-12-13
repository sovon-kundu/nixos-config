{ config, lib, pkgs, inputs, ... }:

{
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # SDDM with Pixie theme
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "pixie";
    package = pkgs.kdePackages.sddm;
    extraPackages = with pkgs.kdePackages; [ qtsvg qtdeclarative qt5compat ];
  };

  environment.systemPackages = [
    (inputs.pixie-sddm.packages.${pkgs.stdenv.hostPlatform.system}.pixie-sddm.override {
      background = ../assets/myBackground.png;
      avatar = ../assets/myAvater.png;
    })
  ];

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
