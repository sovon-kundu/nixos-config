{ config, lib, pkgs, inputs, ... }:

let
  unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    config = config.nixpkgs.config;
  };
  onlyoffice-wrapped = pkgs.symlinkJoin {
    name = "onlyoffice-desktopeditors";
    paths = [ pkgs.onlyoffice-desktopeditors ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/onlyoffice-desktopeditors \
        --add-flags "--system-title-bar"
    '';
  };
in

{

  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "sovon" ];
  virtualisation.virtualbox.guest.enable = true;

  nixpkgs.config.allowUnfree = true;

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
  };


  environment.systemPackages = (with pkgs; [
    # System utilities
    wget
    tree
    libnotify
    networkmanager
    unzip
    gparted

    # Shell and terminal
    kitty
    starship
    fastfetch
    psmisc

    # Text editors
    vim
    gnome-text-editor

    # File managers
    nautilus

    # Hyprland and Wayland
    hypridle
    hyprlock
    hyprsunset
    hyprpolkitagent
    waybar
    rofi
    mako
    awww
    grim
    slurp
    wl-clipboard
    cliphist
    brightnessctl
    qt5.qtwayland
    qt6.qtwayland

    # Desktop utilities
    nwg-look
    networkmanagerapplet
    pavucontrol
    playerctl
    fzf
    vlc
    loupe

    # User pkg
    xdg-user-dirs
    spotify

    # Development tools
    git
    gcc
    gnumake
    clang
    clang-tools
    lua-language-server
    quickshell
    jdk25

    # Office tools
    libreoffice
    papers
    onlyoffice-wrapped

    # Monitoring and system information
    btop

    # Audio visualizer and terminal decoration
    cava
    cmatrix

    # File viewing and text utilities
    bat
    ripgrep

  ]) ++ (with unstable; [
    # Browsers
    brave-origin
    librewolf

    # Text editors
    neovim
    vscode

    # Gaming
    prismlauncher

    # File managers
    yazi
  ]);
}
