{ pkgs, ... }:

{
  home.username = "jiman";
  home.homeDirectory = "/home/jiman";
  home.stateVersion = "26.05";

  # Kitty configuration
  xdg.configFile."kitty/kitty.conf".source =
    ./dotfiles/kitty/kitty.conf;

  xdg.configFile."kitty/current-theme.conf".source =
    ./dotfiles/kitty/current-theme.conf;

  # Bash prompt
  programs.bash = {
    enable = true;

    initExtra = ''
      PS1='\n\[\033[1;38;2;245;194;231m\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\$\[\033[0m\] '
    '';
  };
}
