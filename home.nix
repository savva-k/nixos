{ config, pkgs, ... }:

{
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    tree
    curl
    htop
    wget
    fuzzel # launcher, fuzzy finder
  ];

  programs.home-manager.enable = true;
  programs.ghostty.enable = true;

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;

    configType = "lua";
    extraConfig = builtins.readFile ./home/hyprland.lua;
  };

  programs.git = {
    enable = true;

    settings = {
      user.name = "Savva Kodeikin";
      user.email = "savva.kodeikin@gmail.com";
      init.defaultBranch = "master";
      pull.rebase = false;
    };
  };
}

