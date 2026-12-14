
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/desktop.nix
    ./modules/immich.nix
  ];

  # ==========================================
  # Bootloader
  # ==========================================

  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 2;
  };

  boot.loader.efi.canTouchEfiVariables = true;

  # ==========================================
  # Networking
  # ==========================================

  networking.hostName = "mahleb";
  networking.networkmanager.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [];
    allowedUDPPorts = [];
    allowPing = true;

    interfaces."tailscale0".allowedTCPPorts = [ 22 ];
  };

  # ==========================================
  # Remote Access
  # ==========================================

  services.tailscale = {
    enable = true;
    openFirewall = false;
  };

  services.openssh = {
    enable = true;
    openFirewall = false;

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # ==========================================
  # Security
  # ==========================================

  security.sudo.extraConfig = ''
    Defaults timestamp_timeout=15
  '';

  # ==========================================
  # Locale and Time
  # ==========================================

  time.timeZone = "America/Los_Angeles";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "zh_CN.UTF-8/UTF-8"
  ];

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      kdePackages.fcitx5-chinese-addons
      fcitx5-gtk
    ];
  };

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # ==========================================
  # Desktop Environment
  # ==========================================

  services.xserver.enable = true;

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  # ==========================================
  # Graphics
  # ==========================================

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # =========================================
  # Hardware
  # ==========================================
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # =========================================
  # Audio
  # ==========================================

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ==========================================
  # User Account
  # ==========================================

  users.users."jiman" = {
    isNormalUser = true;
    description = "jingwen";

    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd"
    ];

    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # ==========================================
  # Nix Configuration
  # ==========================================

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Compatibility with conventional binaries
  programs.nix-ld.enable = true;

  # ==========================================
  # Virtualization
  # ==========================================

  virtualisation.libvirtd = {
    enable = true;

    qemu = {
      swtpm.enable = true;
    };
  };

  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  # ==========================================
  # Gaming
  # ==========================================

  programs.steam = {
    enable = true;

    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];

    remotePlay.openFirewall = false;
    dedicatedServer.openFirewall = false;
    localNetworkGameTransfers.openFirewall = false;
  };

  # ==========================================
  # Programs
  # ==========================================

  programs.firefox.enable = true;

  programs.tmux = {
  enable = true;
  terminal = "tmux-256color";
  historyLimit = 100000;
  escapeTime = 0;

  extraConfig = ''
    set -g mouse on
  '';
  };

  # ==========================================
  # System Packages
  # ==========================================

  environment.systemPackages = with pkgs; [

    # Terminal and utilities
    vim
    neovim
    wget
    curl
    git
    ripgrep
    fd
    fzf
    tree
    btop
    fastfetch
    unzip
    zip
    jq

    # Nix utilities
    nix-output-monitor
    nix-tree
    nvd
    nh

    # Hardware and disk management
    pciutils
    usbutils
    gparted

    # Communication
    discord
    element-desktop

    # Art
    aseprite
    krita
    blender
    inkscape

    # Game development
    godot

    # Programming
    vscode
    gcc
    gdb
    gnumake
    cmake
    python3
    nodejs
    julia-bin
    miktex

    # Media
    vlc
    ffmpeg
    obs-studio

    # Compatibility
    appimage-run

    #services
    #immich
   
  ];

  # ==========================================
  # Shell Aliases
  # ==========================================

  environment.shellAliases = {
   rebuild = "sudo nixos-rebuild switch --log-format internal-json -v |& nom --json";
   disks = "lsblk -o NAME,LABEL,SIZE,FSTYPE,MOUNTPOINTS";
   ports = "sudo ss -tulnp";
   config = "sudo vim /etc/nixos/configuration.nix";
  };

  # ==========================================
  # Swap
  # ==========================================

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16384;
    }
  ];

  # ==========================================
  # System State Version
  # Do not change when upgrading NixOS.
  # ==========================================

  system.stateVersion = "26.05";
}
