{ config, pkgs, ... }:

{
  imports = [
    ../common/programs/zsh.nix
    ./hyprland
    ./programs/git.nix
    ./programs/ghostty.nix
    ./programs/fuzzel.nix
    ./programs/zsh.nix
    ./programs/zed.nix
    ./programs/keepassxc.nix
  ];

  home.username = "user";
  home.homeDirectory = "/home/user";

  # Bibata cursor
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  # Set once, keep stable across upgrades
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    # Terminal utilities
    bat                 # cat
    eza                 # ls
    fd                  # find
    ripgrep
    fzf                 # fuzzy finder
    jq
    yq-go
    tree
    unzip
    zip
    wget
    curl

    # System utilities
    btop
    fastfetch
    pciutils
    usbutils

    # Fonts
    nerd-fonts.jetbrains-mono

    # Wayland utilities
    wl-clipboard
    grim
    slurp
    swappy
    brightnessctl

    # File manager
    yazi

    # GUI applications
    pavucontrol
    networkmanagerapplet
    blueman
    mpv
    imv
  ];

  programs.home-manager.enable = true;

}
