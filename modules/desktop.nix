{ config, lib, pkgs, ... }:

{
  # Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Let hyprlock check your password
  security.pam.services.hyprlock = { };

  # Graphics
  hardware.graphics.enable = true;

  # Polkit
  security.polkit.enable = true;
  security.polkit.enablePkexecWrapper = true;

  # XDG Desktop Portal
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
    ];
  };
}
