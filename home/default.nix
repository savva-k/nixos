{ config, pkgs, ... }:

{
  imports = [
    ./hyprland
    ./programs/git.nix
    ./programs/ghostty.nix
    ./programs/fuzzel.nix
  ];

  home.username = "user";
  home.homeDirectory = "/home/user";

  # Set once, keep stable across upgrades
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    tree
    curl
    htop
    wget
  ];

  programs.home-manager.enable = true;

}
