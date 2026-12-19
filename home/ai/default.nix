{ config, pkgs, ... }:

{
  imports = [
    ../common/programs/zsh.nix
  ];

  home.username = "ai";
  home.homeDirectory = "/home/ai";

  # Set once, keep stable across upgrades
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    # Terminal utilities
    ripgrep
    jq
    tree
    unzip
    zip
    wget
    curl
  ];

  programs.home-manager.enable = true;

}
