{
  host,
  variablePath,
  pkgs,
  options,
  ...
}:
let
  vars = import variablePath;
in
{
  networking = {
    hostName = host;
    hostId = vars.hostId;

    networkmanager.enable = true;

    firewall = {
      enable = true;
      allowedTCPPorts = vars.networkingAllowedTCPPorts or [ ];
      allowedUDPPorts = vars.networkingAllowedUDPPorts or [];
    };
  };
}
