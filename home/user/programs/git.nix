{ pkgs, ... }:

{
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
