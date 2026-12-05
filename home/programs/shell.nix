
{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "eza -lah --icons";
      ls = "eza --icons";
      cat = "bat";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos#nixos";
      update = "nix flake update ~/nixos";
      cleanup = "sudo nix-collect-garbage -d";
    };

    history = {
      size = 10000;
      save = 10000;
      share = true;
    };
  };

  programs.starship = {
    enable = true;

    settings = {
      add_newline = true;

      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[➜](bold red)";
      };
    };
  };

  programs.zoxide.enable = true;
  programs.fzf.enable = true;
}
