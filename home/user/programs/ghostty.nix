{ ... }:

{
  programs.ghostty = {
    enable = true;

    settings = {
      command = "zsh";
      shell-integration = "zsh";
    };
  };
}
