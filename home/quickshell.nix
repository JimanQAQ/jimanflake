{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/robbs-nixos/config";
in
{
  home.packages = with pkgs; [
    quickshell
    qt6.qt5compat
    qt6.qtimageformats

    # Desktop utilities
    libnotify
    playerctl
    brightnessctl
    ddcutil
    upower
    alsa-utils
    pulseaudio
    cliphist
    wl-clipboard
    grim
    slurp
    wf-recorder
    gammastep
    imagemagick
    vips

    # Python dependencies
    (python3.withPackages (ps: with ps; [
      dbus-python
      pygobject3
      flask
      requests
    ]))
  ];

  xdg.configFile = {
    "quickshell".source =
      config.lib.file.mkOutOfStoreSymlink "${dotfiles}/quickshell";

    "scripts".source =
      config.lib.file.mkOutOfStoreSymlink "${dotfiles}/scripts";
  };
}
