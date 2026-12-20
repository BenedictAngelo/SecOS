{
  host,
  variablePath,
  ...
}: let
  inherit
    (import variablePath)
    hostId
    networkingAllowedTCPPorts
    networkingAllowedUDPPorts
    ;
  thisHostId = hostId;
in {
  networking = {
    hostName = host;
    hostId = thisHostId;

    networkmanager.enable = true;

    firewall = {
      enable = true;
      allowedTCPPorts = networkingAllowedTCPPorts or [];
      allowedUDPPorts = networkingAllowedUDPPorts or [];
    };
  };
}
