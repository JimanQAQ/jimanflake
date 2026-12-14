{ pkgs, inputs, ... }:

let
  unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
  };
in
{
  services.immich = {
    enable = true;
    package = unstable.immich;
    host = "0.0.0.0";
    port = 2283;
    openFirewall = false;
    mediaLocation = "/mnt/photos/immich";
  };

  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 2283 ];

  fileSystems."/mnt/photos" = {
    device = "/dev/disk/by-uuid/ba0cdefe-bde5-418a-844c-3b4d7cf0fd4f";
    fsType = "ext4";
  };

  systemd.services.immich-server.unitConfig.RequiresMountsFor = "/mnt/photos/immich";
}