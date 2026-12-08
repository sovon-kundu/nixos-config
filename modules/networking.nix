{ config, lib, pkgs, ... }:

{
  networking.networkmanager.enable = true;
  networking.hostName = "NixOS-BTW";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Open ports in the firewall
  # networking.firewall.allowedTCPPorts = [ 22 80 443 ];
  # networking.firewall.allowedUDPPorts = [ 53 ];

  # Disable firewall (not recommended)
  # networking.firewall.enable = false;
}
