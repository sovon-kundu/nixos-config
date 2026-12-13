{ ... }:

{
  # Delete generations older than 14 days, once a week
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Store identical files only once
  nix.settings.auto-optimise-store = true;

  # Keep the boot menu short
  boot.loader.systemd-boot.configurationLimit = 10;

  # Compressed swap in RAM, used before the disk swap
  # zramSwap.enable = true;
}
