{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    kitty
  ];

  # ==========================================
  # Fonts
  # ==========================================
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    nerd-fonts.noto
    material-symbols
  ];
}
