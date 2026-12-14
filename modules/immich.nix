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
    host = "127.0.0.1";
    port = 2283;
    openFirewall = false;
  };
}