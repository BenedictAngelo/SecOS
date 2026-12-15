{
  pkgs,
  host,
  options,
  ...
}:

let
  inherit (import ../../hosts/${host}/variables.nix) hostId;
in
{
  networking = {
    hostName = "${host}";
    hostId = hostId;

    networkmanager.enable = true;

    timeServers = options.networking.timeServers.default ++ [ "pool.ntp.org" ];

    firewall = {
      enable = true;

      # Globally accessible TCP ports
      allowedTCPPorts = [
        80
        443
        59010
        59011
        8080
      ];

      # Globally accessible UDP ports
      allowedUDPPorts = [
        59010
        59011
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    networkmanagerapplet
  ];
}
