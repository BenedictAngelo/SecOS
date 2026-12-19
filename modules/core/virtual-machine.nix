{
  pkgs,
  lib,
  users,
  ...
}:

{
  # Paprika replaces the clipboard/file-transfer functionality
  # of the standard SPICE guest agent.
  services.spice-vdagentd.enable = false;

  # Allow the logged-in user to access the SPICE virtio channel.
  services.udev.extraRules = ''
    SUBSYSTEM=="virtio-ports", ATTR{name}=="com.redhat.spice.0", OWNER="${users}", MODE="0600"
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
