{
  host,
  pkgs,
  username,
  ...
}:
{
  imports = [
    ../../hosts/${host}
    ../../modules/drivers
    ../../modules/core
  ];
  # Enable GPU Drivers
  drivers.amdgpu.enable = false;
  drivers.nvidia.enable = false;
  drivers.nvidia-prime.enable = false;
  drivers.intel.enable = false;

  # Enable SPICE Guest Services
  services.spice-vdagentd.enable = false;

  # General Virtualization Settings but cant be enable along with paprika
  #vm.guest-services.enable = true;

  # Allow the logged-in user to access the SPICE virtio channel.
  services.udev.extraRules = ''
    SUBSYSTEM=="virtio-ports", ATTR{name}=="com.redhat.spice.0", OWNER="${username}", MODE="0600"
  '';

  # Run Paprika inside the user's graphical session.
  systemd.user.services.paprika-vdagent = {
    description = "Paprika SPICE clipboard agent";

    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    environment = {
      RUST_LOG = "info";
    };

    serviceConfig = {
      ExecStart = "${pkgs.paprika-vdagent}/bin/paprika-vdagent";
      Restart = "on-failure";
      RestartSec = 3;
    };
  };
}
