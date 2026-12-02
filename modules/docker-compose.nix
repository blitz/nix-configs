# Allow running `docker-compose` without requiring a system-wide
# docker daemon.
{
  lib,
  pkgs,
  config,
  ...
}:
let
  cfg = config.blitz.docker-compose;
in
{
  options = {
    blitz.docker-compose.enable = lib.mkEnableOption "root-less docker-compose";
  };

  config = lib.mkIf cfg.enable {

    virtualisation.podman = {
      enable = true;
      dockerCompat = true;
      dockerSocket.enable = true;

      # Required for container-to-container DNS in docker-compose.
      defaultNetwork.settings.dns_enabled = true;
    };

    environment.systemPackages = [
      pkgs.docker-compose
    ];
  };
}
