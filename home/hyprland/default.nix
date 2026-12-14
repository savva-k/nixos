{ ... }:

{
  imports = [
    ./waybar
    ./hyprlock.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;

    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;

    extraLuaFiles = {
      appearance = {
        content = ./appearance.lua;
        autoLoad = false; # loaded from hyprland.lua
      };

      cursor = {
        content = ./cursor.lua;
        autoLoad = false;
      };

      input = {
        content = ./input.lua;
        autoLoad = false;
      };

      keybindings = {
        content = ./keybindings.lua;
        autoLoad = false;
      };

      monitors = {
        content = ./monitors.lua;
        autoLoad = false;
      };

      waybar = {
        content = ./waybar/waybar.lua;
        autoLoad = false;
      };
    };
  };
}
