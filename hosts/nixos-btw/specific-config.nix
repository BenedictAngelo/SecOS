{ pkgs, host, ... }:

{
  services.openssh = {
    enable = true;

    # Firewall rules are managed by network.nix
    openFirewall = false;

    settings = {
      PermitRootLogin = "no";

      # Require SSH key authentication
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
    };
  };

  # GVFS workaround for this host's Home Manager setup
  systemd.services."home-manager-${host}".environment = {
    GIO_USE_VFS = "local";
    GVFS_DISABLE_FUSE = "1";
  };
}
