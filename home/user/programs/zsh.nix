
{ pkgs, ... }:

{
  programs.zsh = {
    shellAliases = {
      ll = "eza -lgah --icons=auto";
      ls = "eza --icons=auto";
      cat = "bat";
      rebuild = "sudo nixos-rebuild switch --flake ~/workspace/nixos#nixos";
      update = "nix flake update ~/workspace/nixos";
      cleanup = "sudo nix-collect-garbage -d";
    };
  };

  programs.zoxide.enable = true;
  programs.fzf.enable = true;
}
