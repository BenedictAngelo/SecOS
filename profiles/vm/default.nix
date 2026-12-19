{
  host,
  pkgs,
  username,
  inputs,
  ...
}:

let
  paprika-vdagent = pkgs.callPackage ../../modules/core/virtualization/virt-machine.nix {
    src = inputs.paprika-vdagent;
  };
in
{
  imports = [
    ../../hosts/${host}
    ../../modules/drivers
    ../../modules/core
  ];

  # GPU drivers
  drivers.amdgpu.enable = false;
  drivers.nvidia.enable = false;
  drivers.nvidia-prime.enable = false;
  drivers.intel.enable = false;

  vm.guest-services = {
    enable = true;
    spice.enable = false;
  };
  # Paprika replaces the stock SPICE clipboard agent.
  services.spice-vdagentd.enable = false;

  # Install Paprika.
  environment.systemPackages = [
    paprika-vdagent
  ];

  # Give the user access to the SPICE virtio channel.
  services.udev.extraRules = ''
    SUBSYSTEM=="virtio-ports", ATTR{name}=="com.redhat.spice.0", OWNER="${username}", MODE="0600"
  '';

  # Paprika user service.
  systemd.user.services.paprika-vdagent = {
    description = "Paprika SPICE clipboard agent";

    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    environment.RUST_LOG = "info";

    serviceConfig = {
      ExecStart = "${paprika-vdagent}/bin/paprika-vdagent";
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}
