{
  host,
  variablePath,
  ...
}: let
  var = import variablePath;
  inherit
    (var)
    hostId
    networkingAllowedTCPPorts
    networkingAllowedUDPPorts
    ;
  whatHostId =
    if hostId == null
    then "null"
    else hostId;
in {
  networking = {
    hostName = host;
    hostId = whatHostId;

    networkmanager.enable = true;

    firewall = {
      enable = true;
      allowedTCPPorts = var.networkingAllowedTCPPorts or [];
      allowedUDPPorts = var.networkingAllowedUDPPorts or [];
    };
  };
}
